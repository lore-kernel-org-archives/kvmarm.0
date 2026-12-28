Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441505;
	b=LlrKBUGKvWHxbpmIBISMrEFNJ3v7/l3KJGy3BLxcZHIuuYi6ZARF8gddUTykSAeNQgGR
	 ueXmdM6wGhWAcoct1/mIlYbWeo90ZceroDdbtwdr9LDC5WXrkkDaLAidDEdu/zgMSneXj
	 Qq4wOQ7TCyazmDR7LiEF7BE+4kUAui7UKJhFy2dP9xXAm8d7XC4rDK7TtK3thdiavE6Bx
	 4ClgfdVo/0SoULiwFNy2CZAky0eBDIAqWdQvBnY5aAUKuYbu7x7Ws7ANQMLf6vf8d45O4
	 I3Gn0m93/djBsw6RifpBzTXybqUrczqqG2HPx3eZ0gCmBYvfKt/4963O63PCYyVLh/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
	b=io0hSMIIiD+Qz5zw/1UCk7IJxtVG4jpoBY62Zsbo84NT9UkT7r1J6p8qHp3FIPcWjLZa
	 6xnew+iBLk+vLeeFJYV6XtppgR5KzVEGu3Hgxn0GRiAWyiTETh12P9GQkNqSxvsiU8QbX
	 WZig/HWBsBUz1TEE1BbVmyAmj5uuhyhYlMpxsPgbEdruLxeUfW7zg2aFttSpkefvBPoP2
	 kH6mbwVLRnEsQL6W4w8xcnUHnUypmy7IJ6n02kyB8/okrGrAZHLVtBwiY9in7OBRInuXm
	 Cr7Ew8FjA/+kdoyJORUci4Pq0J/qsY11bYvrYTM9mpY280AW7Q1U8TcwU4q7AVp2TCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1g5JSIa;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0E1606A684
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 07:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0E1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1g5JSIa
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso46956425e9.0
        for <kvmarm@lists.linux.dev>; Sun, 27 Dec 2026 23:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441503; x=1799046303; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=N1g5JSIawwS+e7bIcyOisMThCKeO6CyoX0FWz2X8d7QLC1oX+TtIfmRbG1TLUWd2V+
         w7UAos4rhlJkx53/NHLFWny1JmWVjKvATvr1xNC/kC+BpmBN0CiItg6FZFT3jtGP4c9v
         Tg+ommWwbAZVQON1ur9VH5H9OvTHIaQycMs3GRQrIkz4SDoB8hXrqtwR8PZAQkRGPxzB
         4AHjrxcv43ODrdVPhNsxuEwmNNW1lZ7myhTCbebRQ6K/nDGzxq5inBxNdi6xD7vmilRu
         BKv5/vfSXHnZizU+DOkcnJMII8EST5LiHH+7ye06xflumhqHdpZ8AhbBQT3n0dwr2pjp
         YdOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441503; x=1799046303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=JKur4ry5b7ZislaERnwZpZKlnTK36XbkzJysG8ud4f10VTDIHNcaLspY/tqN/RKjY7
         Uu+hdJKgRZVbCZNCVIr4oHDqmePiSLQtJcrpnooJO1jF4WnXsPWYP5CLg7VIiYojBPBz
         Vv6tnMllPNygTdt1n9JHLl8sQirTlSCzByPGLGlBrGgKPqdHytss7hS7STru2mwSvIdJ
         XKNSLITpAi97q308uDMgVEoSo8oMei2lIzqOk7zCNxfJV5vgsr6JmGQvJ1zVJ52qkfTX
         VWF1u+N3HIyfRdwogSzxOutfrmoQ3mkPMj2MxIsQOIt1WoIyjEatDqo8XbZOZDAu/o+5
         xj7g==
X-Forwarded-Encrypted: i=1; AL+hErEReWN7DPbN3tyqfj12lX30b5Fmd1zB9InvfT7m7dcPFVKIAwdm9LWBTD/Yqda75fOjx4LBhY4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHpifLDa0kDsiEapE9dls/DaX8QMJzYhmKMWjnb13/DQE4hv7GL
	G7iJ80yyoB6RJQMlht/eCju9jYOBNCrn9dkqIzY7twUh7eKIV+b40zwe
X-Gm-Gg: AZFdTZeCr1vgveTz7mOguQUgmbTLuV/85TfTypIVdRq9BM0na8UGyRgU5LjOHnkDbiP
	P20Iv2io3F48JYFU9mv/Ulbcg3dkFs0MXKnPmX0uEW9ntfKGk6j8Wp4CAxqXbSPbDDP52xmno8O
	2E0NVFfXsYSc6/L3tFh4aKGVYyOEwe5vUITyJ8VO1BecMbowc1F02ZDDBniZw3npwpsr0ncDOET
	ycMSfeuq3fG3HO8XY1xOFLbdUaK0WaOCWBPla0kxxmYwAXgVwZrgvdYrhO8bOqPba/cZQS/H7dW
	baMSBY5thpTE0Tc8vX+9FZWBVF5q0cCoM0uOiqzny867JNSMcP568Rwp8Jjb5xa9FcK74pqsNe0
	iCiyeGJ/CNc4+UJSJDgzOuA5nBafBqLieP0FSI5ab28/a29u324G3QkRG8aK/7f1w7evhzoFw4W
	H9osJuH2lN9MsPegExYK0Pi1StWKaW3GG3ECl4bz+HrT5/JG60mfsumA3CUBJVXKCOnmlFk9eP5
	rso3Nqvh2WWGzGWY1w4L1aoNQaYXgLw3sk/F9Exv3RR1nK8Ai8HUcsIdogOOR/SZvuBB+RYor1f
	/HIIvkqBRcRxyq//THTjkfQeqx9HJTDGIiLHGI6GgdFutTLhZcHa4S33QCGHpfXKS22SDSQcKU2
	qguTkeD8xjnpmcw==
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr287285085e9.15.1798441503115;
        Sun, 27 Dec 2026 23:05:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 4/5] KVM: arm64: timer: Add KUnit tests for timer helpers
Date: Mon, 28 Dec 2026 12:04:15 +0500
Message-ID: <01d16e7f43f0c775ef51b5ef1a318d7f8812b858.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Test the boundaries of the two helpers that far away deadlines rely on:
kvm_counter_cycles_to_ns() on both sides of the cyc2ns() overflow, when
it saturates and when a cycle is shorter than a nanosecond, and
timer_hw_cval() for expired deadlines and for deadlines just below, at
and far beyond 2^63 counts ahead.

Require KUNIT=y: arm64 KVM, and so arch_timer.o, is built into vmlinux,
and a bool depending on KUNIT alone could be set with KUNIT=m.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/Kconfig      | 12 +++++++
 arch/arm64/kvm/arch_timer.c | 68 +++++++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea08..85ef29f 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -57,6 +57,18 @@ config PTDUMP_STAGE2_DEBUGFS
 
 	  If in doubt, say N.
 
+config KVM_ARM_TIMER_KUNIT_TEST
+	bool "KUnit tests for KVM arm64 timers" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  Test conversion of guest timer cycle deltas to nanoseconds, including
+	  overflow boundaries and saturation, and the hardware CVAL translation
+	  for AmpereOne erratum AC04_CPU_14.
+
+	  This is intended for developers testing KVM timer changes.
+	  If unsure, say N.
+
 config NVHE_EL2_DEBUG
 	bool "Debug mode for non-VHE EL2 object"
 	default n
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 315d112..6c20ce2 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -21,6 +21,10 @@
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
 
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+#include <kunit/test.h>
+#endif
+
 #include "trace.h"
 
 static struct timecounter *timecounter;
@@ -1836,3 +1840,67 @@ int kvm_vm_ioctl_set_counter_offset(struct kvm *kvm,
 
 	return ret;
 }
+
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+static void kvm_timer_cycles_to_ns_test(struct kunit *test)
+{
+	/* 2 ns per cycle */
+	struct cyclecounter cc = { .mult = BIT(31), .shift = 30 };
+	struct timecounter tc = { .cc = &cc, .mask = BIT_ULL(30) - 1 };
+	struct arch_timer_context ctx = {};
+	u64 max = div_u64(U64_MAX - tc.mask, cc.mult);
+
+	/* cyc2ns() up to its overflow point, the wide multiplication after it */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, max), 2ULL);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max, &tc, max), max * 2);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max + 1, &tc, max),
+			(max + 1) * 2);
+	/* Saturated, so that it can be added to the current time */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, U64_MAX, &tc, max),
+			(u64)KTIME_MAX / 2);
+
+	/* 1/8 ns per cycle: an unexpired timer is never 0 ns away */
+	cc.mult = 1;
+	cc.shift = 3;
+	tc.mask = 7;
+	ctx.ns_frac = 0;
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, U64_MAX), 1ULL);
+}
+
+static void kvm_timer_hw_cval_test(struct kunit *test)
+{
+	static const struct {
+		u64 cval, now, hw;
+	} cases[] = {
+		/* Expired: the counter */
+		{ 100, 100, 100 },
+		{ 0, BIT_ULL(63), BIT_ULL(63) },
+		/* Less than 2^63 counts ahead: the guest's CVAL */
+		{ 101, 100, 101 },
+		{ 100 + BIT_ULL(63) - 1, 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, U64_MAX - 1, U64_MAX },
+		/* 2^63 or more counts ahead: counter + 2^63 - 1 */
+		{ 100 + BIT_ULL(63), 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, 0, BIT_ULL(63) - 1 },
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++)
+		KUNIT_EXPECT_EQ_MSG(test, timer_hw_cval(cases[i].cval, cases[i].now),
+				    cases[i].hw, "cval %#llx now %#llx",
+				    cases[i].cval, cases[i].now);
+}
+
+static struct kunit_case kvm_timer_test_cases[] = {
+	KUNIT_CASE(kvm_timer_cycles_to_ns_test),
+	KUNIT_CASE(kvm_timer_hw_cval_test),
+	{}
+};
+
+static struct kunit_suite kvm_timer_test_suite = {
+	.name = "kvm-arm64-timer",
+	.test_cases = kvm_timer_test_cases,
+};
+
+kunit_test_suite(kvm_timer_test_suite);
+#endif /* CONFIG_KVM_ARM_TIMER_KUNIT_TEST */
-- 
2.43.0

