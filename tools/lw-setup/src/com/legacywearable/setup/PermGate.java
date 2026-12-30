package com.legacywearable.setup;

import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/** Latch between install thread and LwPermsActivity returning to Manager. */
final class PermGate {
    private static final Object LOCK = new Object();
    private static CountDownLatch latch;

    private PermGate() {}

    static void begin() {
        synchronized (LOCK) {
            latch = new CountDownLatch(1);
        }
    }

    static void complete() {
        synchronized (LOCK) {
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
            throw new InterruptedException("Permission step timed out");
        }
    }
}
