Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912025;
	b=f0czMVi7UbCb1VIFa3tJboMcR0K3fuoTpVCxwQsgRpFdOAnaUVu2TboXIyM9Pc1thKK0
	 yS2hCjRjGetmgn7pzI+G9AVMx18KBjL9W2TkZab08H0uaiiHQrsJkJVjKGN7nrCUREd6m
	 CjFTpf2+Mt1+vv8pw4sG5xxb7Mq2R4auvVfBkVCGECRGCtAkXyiCIUUWwjcdcom4c5zsO
	 bRYOktAdKY24WaStJINjo8Q2rQNAkr8nVtB14ccgyg8dF5999zkhcb7HSvl6q8sjEL+JX
	 r2F/Rgdp8IZh+sRjny/OdOKgBQ27LGd7fIVnEzwcE8+VdzPGbwUISyvnN09EZxNk5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bK7xkSa00HKEuQMJrqx1ZziwOfw7nLj8A1Sf4XXM5bg=;
	b=eprv6SZrvnn6tnqC9Y6UfsYfpN9n6cS7TXYnQlHcjE+u637jQhOFknXuFyUJ2iMqTYJh
	 H9WhSSnC65vNmeFTkaP5MFO0Raz04BL5TEY5Kjf1cOablwJY0ZqC89CcC0T4WSjpPTzgz
	 XHMCHtY0gTFPwTQqNJqdJ1HPscL3KHod755T++gvhrrsVR1vyTAgXmfvEiN3NSq1LWUZ2
	 688DgPt6ExRosiOsje86ZkKDHJEef+++qd9qcvtA4oHsFPiWP3Dbw3pTKGC6qBp9HkxKz
	 JY8SQvS/laK577V0d/q5Yu+nP7I5btF3ZCWaa4US+gBBisMvh3XnBnjOiCyMz5Cm2yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEEGhE57;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319D2606A327
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 14:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEEGhE57
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1270545f8f.2
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 06:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912023; x=1797516823; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bK7xkSa00HKEuQMJrqx1ZziwOfw7nLj8A1Sf4XXM5bg=;
        b=vEEGhE57+M8xF03NoYuQSdUpRhTeJCO5dw3rae38KyWJ4vNhhuskr2vZgrfkKFlOoF
         q52GHCPnLTtBM2pO6T+LfCSPXFSRHdSUxtQ032u4sP9aTQUytv4ec6ek2u+hWvdC4HGt
         tQ4vc+rpN5WPo2g2DI2R/wqn2cKqS9g1TW36XEGlo/OjqqFg9qIGD3Dry3wgQ/NGiHej
         Uoi4FqUZn9U82h0Lr6jEXTvPMAaqITAdUxxqCLZjZIQoxgj+8G8Vdo9lQdLOU5WV0zXv
         NxZoaMdbM8xg44Sr0q1bnQWM+VemNYUNqa0YTPKe/Fqj0wGQLPdYOw5ZLtASWgXdXwMY
         MF1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912023; x=1797516823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bK7xkSa00HKEuQMJrqx1ZziwOfw7nLj8A1Sf4XXM5bg=;
        b=ceFLjH0q1JL36pueQ/P1/JRPJOfEpzUANBzBiA3e3IXlK2gMQnCQMTxaMPmDEZAyrX
         KvTYatk3gb8fg5vlmzJZdzlHCBEGBnd85KmKWUnSz/usUxWTRAR7G5jdH5G6l3kINxIO
         Smg55Fnk7HCEuDUqiF2Rb9ktZ3glPM4+WbsgF6FTPkFsCeUyDej3rwsv2eKuyP+ADzZT
         w5zJy4n0W5X+ZBa0Pvd8OdT+bPSe98hSciju++7rjV0iN3jRESyYfa3QtrZspEEAUzr1
         4TCbbgWWrDmYURiu7++DUTllU6AxkKwmDpZaCHgBAxQpc23x2TgQTwdYcnjqxRtEBeqO
         g45A==
X-Forwarded-Encrypted: i=1; AL+hErEfSDdDGuh4OTBl2HE0YwolxVrmAv6Xxck9grhvmwBlQKz2g1eT6KEstfeTz8HaiImeJHu+PrQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8tjTcBfDBLdkVksMnIMkfXEh/ImN3YdKCA8/M/hbIJ+aVahtfH
	dOXiAgEgXP21Fy5pZBp54mcdwJUBkdXbuGLN/9zHnaqr1PaXB7rGX7gb
X-Gm-Gg: AZFdTZfF2t2fXhQWprLVVCemTNueIRO9zudyuF+YKrpyLkrC3DsC0E+ygHodi3TV7gP
	GTYvaXj2VGxz1CVGxzZHFEvZV7dgjMefVrIi+mZvjcw/JIZQRXjF4zGjMOFjbH2aSoKzi7YXf7G
	uHKDrDUoBmUIlvCW2Me2OzUISpwB8KwPMYQUvG3jihKPGijsduv7Qu3+tEu9fYYu7U39izdThV5
	8O7WxzhvV3qc+97Gfwr0BisnvaEig9i0d1W3dUIzDUb0IuJQICgamh2SAItfMvKObu7H/c1ebSx
	5L/Yi6ljNso97UUyrAFC9wPYtX8NxWKIFi68oLnKpyrwWBmEDXhxe5MHt+ZaFWqSuPD8an9nw2S
	SeiN9MYvTM8pP+KsE/bNHs57uyroo7QrhUcdoOto0IW6fc7V9FGM8vwF9Xv5a/nHK/YQqPCnTqI
	k9jJ8w1v+5dN0Dk9WA9Nemcdyo28vaCbfLpkCx0cinX7vYtqvvPg1Uk1olrjQ0gfsE/oNQ1Cj65
	cZ6Vh+dXde4lpRFmi5wgreQ3A/I9GDir87GrhNQUVsoBdggMk9hj9a6N7ttxWIA+DkB/CsxmoYC
	USau1LOoZaxfe9SOJzr2rPw1vk9h4cYwU5lcKQ9o/L6E5KlBxsc4AlK6mmUu8R9GWRYjMUrOfTg
	1VtsknwWRHEci1SMNSqGvQtjWv9Kf
X-Received: by 2002:a05:600c:1d1e:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bc0ed52b44mr115592495e9.24.1796912023341;
        Thu, 10 Dec 2026 06:13:43 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:13:42 -0800 (PST)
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
Subject: [PATCH 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Thu, 10 Dec 2026 19:13:24 +0500
Message-ID: <aca93ec2b0fcfd0370186fab93da311e45f87076.1796901286.git.haseeb.ashraf@siemens.com>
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

kvm_counter_compute_delta() converts the distance to a guest deadline
from counter cycles to nanoseconds with cyclecounter_cyc2ns(), whose
64bit multiplication wraps for a far away deadline, e.g. a guest that
programs CVAL to UINT64_MAX. The result can then be anything,
including 0, which makes an unexpired timer fire early or read back as
expired. The nanoseconds may also not fit in a ktime_t.

Fall back to a wide multiplication when cyc2ns() would overflow, and
bound the result: it is never 0 for an unexpired timer, and never too
large to be added to the current time. Deadlines that cyc2ns() could
already handle are converted as before, and a far away one is waited
for with a single soft timer.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 43 +++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba499aa5..da5546fb71f7 100644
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

