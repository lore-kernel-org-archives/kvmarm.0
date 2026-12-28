Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441480;
	b=KWMACRiFoabDFfFd1P40EOIohcLIZMpNHjbo1GqfRmjiQTgQxGntQfRdUs55VHL6IAzN
	 sM+q6finkHqjJGJHIsR1rixYM86FG2DTDNBnxluitKOf7MtrqkHc96tbiVJZ0qtNCOCJY
	 u97Dj1aVnw4IpKe5k1ko4ODfx5jBY2tE3DnDV46HT/e0/SlWaQ6buzR2vLQPe2Z5kHcbf
	 FsRsVrcPFzhEWn0kD0GsfD20HV9N7ZTEQZR0/HtSCpyCfs1iE4S9N4CM1KaP68DZWISM7
	 ILsncTh2h3XE6xHv3QUhT8ZzZk4goyR15y3cvMZK+uGRW5g4y9KJS9vjBjl0hqxrBEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
	b=XJ4IMo6T0QpmjuQig8jSAKtCTLRzCA0YXJALhHwtYAeDhqn+4si9YSns09LYLURvZhu3
	 7LDw2rm+MpiAeqyHwjXLYNsKOb+e62eZEF9iA2P8V66kMzRZXRMBLTb6IHl6hK35c+wN7
	 C8jTdDwHs+JU/Yx1fPjyICCK/1N/e4oQH/LvRuvL8Ua8XMd3yqnNUJ967Fts+bxjdUq0i
	 eFNn2k3ue8gnkcO8IKfWebW8Bhxty5cdKRTNpv5l0p+VXTHN4j+UxhbGwJUSNLGw9E70O
	 iRT7/joxPMFmZSHqMbUvib0Rs5c1urjVMPDAX/fn3ad509OT1mErSuL1NztFICEmNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqjpUkxC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281BC606A682
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 07:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281BC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqjpUkxC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso48786875e9.1
        for <kvmarm@lists.linux.dev>; Sun, 27 Dec 2026 23:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441478; x=1799046278; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
        b=WqjpUkxCiPNb6oz4GzjbSqo6uAtwaL859ULapj8xO5AP/mO7hPy9bg1bKpaaF1NwBV
         v5Eq1il6aEnoYGWlTy5cP4X8WRlUS44NWh+n2TRYcJGhh0b0b8Z9g/i1Sq+UfVY2eTTJ
         MFuzaAVOQmGIe9162NTAP8FGWt51Z9PYppp0vNokFq1OKJcGMFO7WFF3u8+zxzFxmkYA
         qWYi974GxR9YI/0ub075J72LcECRJuLcHvdxoO1I8IEmO+yAt42b4cQFwS2xR2rkL+Df
         hH8HW1SIJZJa9Aeg9BpC+HfAPr3tAiL54WsLJaxytxFjjFHw/isk/Q2V0xCYBvNb1Luz
         5ipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441478; x=1799046278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
        b=TLQInj7oZsLavODypX+K2yLntNjhgfJU1HpSEuPMW+SYxpVMOsT3XLUUsgLtCpzMUT
         z8jYnoOAyZOuY1EkHLrdN0dodIfSwTwQ7Bhl/o9oCVq0YOwpni4R2CgMBMxYdidAlm/r
         VHTwPzWVOS0VYxRFs0Kj+sEGfjD3RXwxV0n6J0fYfoFHMLNPw7FrvzQ0yn/EEAuUCVTV
         PEtRIVZntEQ2gkCX31lnOpzeGeYSU9nOMbT8Tk52tqm7nFFfh5TsxVIpkEBLFGMO09zA
         Ypb8F4VNe2dqjMEyS/8SA6BV8EFK3rG0W/q4IP4OlJ+AoDQ6A1kNsxsbTzLJ0tMYZ2cf
         pMxQ==
X-Forwarded-Encrypted: i=1; AL+hErHfuUHxBnxhzkyMGpc7ZLc6dm/XPeI6hN6WLMzUyUJ3jBS63SZD1H5BGEWOAukwTlJgAGlAnbo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHWXh6vEJY3fDiVMsNpd5mdhxOoSpTAiTSTtCqzQ6tLg0TIUGEm
	w9JroAoip8+7dlxU0cL/6AGV0iq/J/K7k6oXMYYBLvOFsWTMOlDfnHNk
X-Gm-Gg: AZFdTZe51TOesH0niJJ8XUnvnX82prakhvb2SpNSItpoyeoxu4uaHEwtek8ppVWChKl
	Ex/0zdhTAo1XwCTJZXCZZdi66YY56yw3xIVNlgN8wHJJ6AZVfr364FW/ImAz7XD0m6Y65yN0mUz
	2LfQjC+ZIeo/yIlyDJJz0aDz4K1V87cZUEAZf0K3eVbts7mmcbdNp2VOcLS84ioSUe64OGVFVS4
	Pog5xui/Cn4wXIR3j0VgAZ2CeyGyGgizGr7YvXkh7uoQWAl+wnLSbP/yq3sIZTq1bBlw9FpfXCq
	JAX0zZRbSbMHXlJkAqJrreX+Y5/GpogVQDEjaSr01He+XWKK3oj95PPaQ0pHUhaRKqpq1JSCiUJ
	0kYRxX81e5OHqU65kyWwDB8J+AT9/oVMweU+6eTPlIRtVSHzGu3UeAk55ryAPYw3RgR6IB7b+cB
	qdiWqDQlSFlfpwAX34veIFExhvUr0l8Sus7BJX17few3pjx0+JAMTe4GBvEh6e43K4YoQYoZKlI
	L8d19L31CpYjXVpckUNQ0FFhZDfp7GstwjFN41up+2DzTs+eD63ici8ZyDLhRJoZx7U1g5akpxs
	N5tsSvwoID9YSJ7mT1pVv6Z5hCA4HWiqKyc+pqe5uRDCvdahPsZOfDkeRVqXqKhlZob+1vSekGK
	60WAehyDHe7jF7g==
X-Received: by 2002:a05:600c:c114:b0:4bd:cec4:1357 with SMTP id 5b1f17b1804b1-4bdcf8dab20mr222017485e9.26.1798441478402;
        Sun, 27 Dec 2026 23:04:38 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:36 -0800 (PST)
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
Subject: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Mon, 28 Dec 2026 12:04:12 +0500
Message-ID: <f60ab2d6a468d10204b439ff84b0dd77f9079914.1798440271.git.haseeb.ashraf@siemens.com>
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

kvm_counter_compute_delta() converts the distance to a guest deadline
from counter cycles to nanoseconds with cyclecounter_cyc2ns(), whose
64-bit multiplication can wrap for a far-away deadline, such as an
all-ones CVAL. This can produce a short timeout or zero for an unexpired
timer. The nanoseconds may also not fit in a ktime_t.

Fall back to a wide multiplication when cyc2ns() would overflow, and
bound the result so that it is nonzero for an unexpired timer and can
be added to the current time. Preserve the existing conversion for
ordinary deadlines.

Fixes: 53e724067a4e ("ARM: KVM: arch_timers: Add guest timer core support")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 43 +++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..da5546f 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -28,6 +28,7 @@ static unsigned int host_vtimer_irq;
 static unsigned int host_ptimer_irq;
 static u32 host_vtimer_irq_flags;
 static u32 host_ptimer_irq_flags;
+static u64 cyc2ns_max_cycles;
 
 static DEFINE_STATIC_KEY_FALSE(has_gic_active_state);
 DEFINE_STATIC_KEY_FALSE(broken_cntvoff_key);
@@ -239,20 +240,40 @@ static irqreturn_t kvm_arch_timer_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static u64 kvm_counter_cycles_to_ns(struct arch_timer_context *timer_ctx,
+				    u64 cycles, const struct timecounter *tc,
+				    u64 max_cycles)
+{
+	const struct cyclecounter *cc = tc->cc;
+	u64 ns;
+
+	if (cycles <= max_cycles) {
+		ns = cyclecounter_cyc2ns(cc, cycles, tc->mask,
+					 &timer_ctx->ns_frac);
+	} else {
+		u64 ns_per_cycle = (cc->mult + BIT_ULL(cc->shift) - 1) >> cc->shift;
+
+		/*
+		 * A far away deadline, for which cyc2ns() would overflow. Do
+		 * the multiplication wide instead, once the cycles have been
+		 * limited so that the result fits in 64 bits.
+		 */
+		cycles = min(cycles, div64_u64(U64_MAX, ns_per_cycle));
+		ns = mul_u64_u32_shr(cycles, cc->mult, cc->shift);
+	}
+
+	/* An unexpired timer must not look expired, nor overflow a ktime_t */
+	return clamp_t(u64, ns, 1, KTIME_MAX / 2);
+}
+
 static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 				     u64 val)
 {
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
-	if (now < val) {
-		u64 ns;
-
-		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
-					 timecounter->mask,
-					 &timer_ctx->ns_frac);
-		return ns;
-	}
+	if (now < val)
+		return kvm_counter_cycles_to_ns(timer_ctx, val - now,
+						timecounter, cyc2ns_max_cycles);
 
 	return 0;
 }
@@ -1454,6 +1475,10 @@ int __init kvm_timer_hyp_init(bool has_gic)
 		return -ENODEV;
 	}
 
+	/* The most cycles that cyc2ns() converts without overflowing */
+	cyc2ns_max_cycles = div_u64(U64_MAX - timecounter->mask,
+				    timecounter->cc->mult);
+
 	err = kvm_irq_init(info);
 	if (err)
 		return err;
-- 
2.43.0

