package com.legacywearable.setup;

import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

/** Simple process-local latch between PackageInstaller callback and install thread. */
final class InstallGate {
    private static final Object LOCK = new Object();
    private static CountDownLatch latch;
    private static final AtomicInteger status = new AtomicInteger(-1);
    private static final AtomicReference<String> message = new AtomicReference<String>(null);

    private InstallGate() {}

    static void begin() {
        synchronized (LOCK) {
            status.set(-1);
            message.set(null);
            latch = new CountDownLatch(1);
        }
    }

    static void complete(int st, String msg) {
        synchronized (LOCK) {
            status.set(st);
            message.set(msg);
            if (latch != null) {
                latch.countDown();
            }
        }
    }

    static void await(long timeoutMs) throws InterruptedException {
        CountDownLatch l;
        synchronized (LOCK) {
            l = latch;
        }
        if (l == null) return;
        if (!l.await(timeoutMs, TimeUnit.MILLISECONDS)) {
            throw new InterruptedException("PackageInstaller timed out");
        }
    }

    static int lastStatus() {
        return status.get();
    }

    static String lastMessage() {
        return message.get();
    }
}
