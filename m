Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912038;
	b=kmfWnvBTtPC24nfwadYnWe/+ieN7PjnP60pyh8+C5OnuJolBSERmKZOVKM/uDV3s65Pf
	 zvzKp6vWYnTo/iLPxv99UaxfiAKOflTutqNY5cTtjZerZM1XWcJL6RAuFlZR0BnCAvGIO
	 VULO0DmgTVPebbj+JIooEyFbNCl4A4C01oj3yRKR/WQIluzlTGs2JX39FEdz+w23vfuOX
	 eFTpuH3PlB+Z+7GrxXZv0sLkfEUWGPhXp8Q4Ip8/G+DkPgCJUqB9TR5vog9sRg1ZBUEar
	 4on4IFRJvbG897G+is8ZY/Tk91RvzaG62FYDl6wJ3ki1TKYRJD63S00Y2cdvwmINq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OgyVhU2wlzJQQ32rfb3egx6nD4tpxTEbMa5L7JC6rdw=;
	b=KkjeHJYrHijx69psuSTKuQ7gUfLEqBNSo7MGDhHBCQUEZKZ/MfdcW2bPq5yBTqL7ZXQ6
	 m2o6qm5+rX86EPGMl4OzASKwnGxEjE8hSqnNU6THzsPNEufJ68kYxVzjusagpnf51WZ6r
	 5zd6E+4i0NcsmLlglSHs0YWM4NP85cA6LT6pWjam8ZDXYe643dcxdeyBeB6SXun8tszKQ
	 Qdvc6XzH6t1eEmnysenWEOuKEQ03WI2PugQMMe8gWSx2gGa3wDVczrhWKagg7/JZFO6lS
	 HtNJcxOdnx9yi7dYmYovth/Yf5hADRjFpTwMxtKgQ4axBx9aDU6P2UDNnmz/qwuSJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIHk5Fr9;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80044606A327
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 14:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80044606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIHk5Fr9
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so1308795e9.1
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 06:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912037; x=1797516837; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OgyVhU2wlzJQQ32rfb3egx6nD4tpxTEbMa5L7JC6rdw=;
        b=GIHk5Fr9lzj0CiaBL3ve87Xu0ZaQ2/8HqDEdN5PUcRwXEDfml7bnvGecN8r1QQ+Ceq
         nN5Yaqlekzhqb3sneck6nCVPi6t9cKtXqckpM8YCPlpn6RXC2nN9dmSCx2DmymmayE4X
         K+PTOq+mFlypzmvEMjSNn4KktlCymjXRmaFLRIm/b3h9+qO4mCIIL4D3vUpVb2mmtKi1
         N9cZgzg+dIUmxfyo3JE81EnkX+XrBa8cAISCe8FBMwQsn9aSYcIZpUfMi/PxOQJxK20J
         JMMEvMnPm8DprWmm9tNzoDef8OfA4JqR3KqlxEIbD0kIyIC8YRbZW4VHE8cjEaTmiTkT
         HQuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912037; x=1797516837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OgyVhU2wlzJQQ32rfb3egx6nD4tpxTEbMa5L7JC6rdw=;
        b=xDmV7RxQkA5mfdQkcTYjPo4Ez6v89vtB4wm1fTH/+/2cWm2zPnF2KtzukZZL0+jxw8
         z/N+8CvRNRA3XvNbi6pjvGoK/OnW2GujxizNvpEB0GD/un9Hr7ElHuDSHoyz+2xyQCWa
         j7sB8coYckEswLsZ/zgbAHZsBegOBfuIK5sXeIMqJngrPnGWe19U/7ThsCZ/YEXdRSFe
         E+SEz6elZCbHCxoXnIDYZowy5Vsa5xc0J2KYeX/sN6OvStqhci9iz5R2+4R8Lzx2tqo0
         yrCC47bvB/tbL8dO4bOARE+9IdTGgw6vRqi52W7QgKDIpXD54eU39WSh9cX0rX/PLTJv
         PayQ==
X-Forwarded-Encrypted: i=1; AL+hErFIgJfERnP9kxdVeiz7KcHWqh42bArqIyY62PEJCl336fGQwWrEFi3uHUvz/tMB6pFT6VC5cFw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8nnzTN4+7tkBuJV86vZ1s73+neS7pxadBsnvJ3YzxYk2+4BaFp
	tdOsloL8oF3aUWwfzWy0bzDSz98Ih4RUgnOYXm139jm77GZ2KKzqVKqL
X-Gm-Gg: AZFdTZcCrUm7BfOPn6lpQFNHrqQn5T+U7OSUcjTgcZEAUufYFeV2ejryo5H+35xMkzY
	xIMLXXGl9RR1WzZX3vcfdXcIMKKwxOH3DW5R3lHvd6dTbKOJJlXtxVD7kcarSvAvtU9qrDi5SVR
	dm+RaArv4rwcJSdT1+B00ppPIBrXc/dmHS/KxDEFLgnaxBTH607Mss0OJW/qs4gWAUmohd6ORfo
	iakT1pdaZI7ZaKh5sC1xci2miiv5699AYSbsZYzWX8AGfpjxO57aiDebjkT2LL0NauhbqAOHypS
	qv6DxMk5QDm7wnkoSncnFah8o+F4EupD6LMcg0mKNMHqjxM7rVHt7TpTsktzsPpKDZySueVhda8
	9OG4osHCdhBLi6ocAFh5WdD9na+I/nGBXi02k4+EckkP7ySXwhTxzYvSWY6k7gREsV+I0JNqALR
	KY+9JeCFzSjDc/YyoaqQJKbwU5Y9d06nlCbAaCZbh/nC3rnJ440Hez6NGktyFOjqbLFwrMlltDB
	17t29exe3xHcnyf1Bwkt8jftElXRVfX1jiPptyVY7G3S1L+AZKPmIRzfCgj5UbEqHZsNDW+LmC3
	j968m0SJ3Dskh5odDoHJr7FKag1p/1wZmyQYrDGSc/XlucaVA9rHhlhcyRAXrZ+7KPL5rlvFAGF
	J2a5f9ldP943cKgzV/RV8lUCdHDe9
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr114422175e9.29.1796912036791;
        Thu, 10 Dec 2026 06:13:56 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:13:55 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 3/5] KVM: arm64: timer: Add KUnit tests for timer helpers
Date: Thu, 10 Dec 2026 19:13:26 +0500
Message-ID: <f73a15a9a0f0b2361cc971b51ead0ef2c4091081.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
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

Test conversion of timer cycle deltas to nanoseconds at the overflow
and saturation boundaries. Also test the AC04_CPU_14 hardware CVAL
translation for expired timers and deadlines on both sides of 2^63.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/Kconfig      | 12 +++++++
 arch/arm64/kvm/arch_timer.c | 65 +++++++++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea0820e52..a59b3d6c6a7a 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -57,6 +57,18 @@ config PTDUMP_STAGE2_DEBUGFS
 
 	  If in doubt, say N.
 
+config KVM_ARM_TIMER_KUNIT_TEST
+	bool "KUnit tests for KVM arm64 timers" if !KUNIT_ALL_TESTS
+	depends on KUNIT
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
index 385da9149d75..2917500f46d6 100644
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
@@ -1827,3 +1831,64 @@ int kvm_vm_ioctl_set_counter_offset(struct kvm *kvm,
 
 	return ret;
 }
+
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+static void kvm_timer_cycles_to_ns_test(struct kunit *test)
+{
+	struct cyclecounter cc = { .mult = BIT(31), .shift = 30 };
+	struct timecounter tc = { .cc = &cc, .mask = BIT_ULL(30) - 1 };
+	struct arch_timer_context ctx = {};
+	u64 max_cycles = div_u64(U64_MAX - tc.mask, cc.mult);
+	u64 ns;
+
+	ns = kvm_counter_cycles_to_ns(&ctx, 123, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, 246ULL);
+	ns = kvm_counter_cycles_to_ns(&ctx, max_cycles, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, max_cycles * 2);
+	ns = kvm_counter_cycles_to_ns(&ctx, max_cycles + 1, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, (max_cycles + 1) * 2);
+	ns = kvm_counter_cycles_to_ns(&ctx, U64_MAX, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, (u64)KTIME_MAX / 2);
+
+	cc.mult = 1;
+	cc.shift = 3;
+	tc.mask = 7;
+	max_cycles = div_u64(U64_MAX - tc.mask, cc.mult);
+	ctx.ns_frac = 0;
+	ns = kvm_counter_cycles_to_ns(&ctx, 1, &tc, max_cycles);
+	KUNIT_EXPECT_EQ(test, ns, 1ULL);
+}
+
+static void kvm_timer_hw_cval_test(struct kunit *test)
+{
+	const u64 now = 123;
+	const u64 limit = BIT_ULL(63);
+
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now, now), now);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now - 1, now), now);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(0, limit), limit);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now + 1, now), now + 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now + BIT_ULL(62) + 1, now),
+			now + BIT_ULL(62) + 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now + limit - 1, now),
+			now + limit - 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(now + limit, now),
+			now + limit - 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(U64_MAX, now),
+			now + limit - 1);
+	KUNIT_EXPECT_EQ(test, timer_hw_cval(U64_MAX, U64_MAX - 1), U64_MAX);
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
+#endif
-- 
2.43.0

