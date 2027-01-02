Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873936;
	b=LNogsllJDyIDJrwgTT3IxlzD+QIBMAKbAA5l3xjC4uOUCiGgvPSyjieupIZVV5tJAzti
	 mDu7Q1kicinU2tH1LUY28nzK3BCOuZemoTfXuW0VUi5EP4rZBbcKqFZyMEQe8W2ofxx/q
	 yLZuwhSN0as05Xuui6bNysHn/JbzghO3sGdCcSU3nWvBxzfPkYefDslk0VDUkAhsxIEaw
	 nF/cDqs9qHo5ntrBQrwWm77WPIP50W5L6E0zhkFQDIl36onY7SD+ztcjgFJg6YABOblrC
	 R3D1sAor3HUrn1M62Id7tqhYOWbcTDLbNmFLcF/v/a15FN6DzcJ4QQ6rYUjYRvWgyXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=;
	b=RNmxBSYsbySqq9yWufzysqN0itJJG5fcEoms6lQjslnLeU+53uBsR8Yn8LKs+u9Kcsr7
	 vw1SGz9L2ms+aZTD9HIGGwuN8oj3r2nt+D0hXpW7p3g4APKazQXoRQWvMIFv02zWtIgEy
	 PjXuFma9q1bEQg95sAi9hSIf9YuHOYbrzZn8dEHM2FKzHas67N/HOBr2l7YudWOUtaSf8
	 ZsOL2LRJt+4LwfSDZOL75JeJe4zpkHznkWtdADmCxkHskzq/nwZ/W11DJ1k8GslMZCL89
	 rCOYDISFlB57369e9D9CbixuHWg+mLDwsBFa2lpKRVmVnZ0E5rfM0NDRpbxUIUq8vPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wvq7j57q;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD29606A685
	for <kvmarm@lists.linux.dev>; Sat,  2 Jan 2027 07:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD29606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wvq7j57q
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso39964475e9.3
        for <kvmarm@lists.linux.dev>; Fri, 01 Jan 2027 23:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873935; x=1799478735; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=;
        b=Wvq7j57q7MNLPKbYRGrGTtwVXwXpktkCPUM3UfcS+4KCyxgYm57B47rouqkcUgDEFd
         z2mrbV9NjEWc5ivrBPdVUUzviHfyxNcIeC88JadQ8V79qdRSTyxYCADLd8ReBM63P6PE
         ++2AB/x8Qxk6mA7rmW5g4nsTe7bECSlSJSejD42qKc33wjSBmf7dVRGBnmKsLYU/Th2i
         MT0m/ilxAaySTcvdx5LlojeGQM9IAVTuXK4Llbx14NkVIkmBql7A+Gy2i0hjNM8sNdxZ
         x1SU3QMsTuGpW0WK3ktpR3rxQv4rvrO/yBkBcdGeGF+SFUss2JuWDOE9Ajl0ts0kmoqQ
         9QMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873935; x=1799478735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=;
        b=1IwJ8JZxAY4VcRHKJuIEjRsLB7X0DaKbFh18NNkAF3ullwHkBtKQHHPuX2FF2uD1jC
         lVcaXJq5WJZ4r95/FmPWR3pZmZAFw9V9RJUYEoX9zLMabZiAHVF44kG/7GvIiBm1XD1D
         f+9vm8sghYCbR1/5yW0xDdZSacOolFeM5cexVDKxSZfnEBHLA+tfepJAQo1pcBIV17eG
         46mzmy+YqwVzhS2/006JnJUnAscy5Ya3Sok+IuuhdG/FQR7+eRxaCZTz5hn4EfzmO5Ny
         ynBeyLKwvrSv7sE2a1GbgdbRyt77GPprNdeMoWRtgZ3fhaNr8GIi6VF2MIzQYDc0X2F8
         X6qA==
X-Forwarded-Encrypted: i=1; AL+hErHPyMvSaqZXaLfmyt4xGnHUFw4cVXabFYjWYQeHF50jQr2/aMwpfgnsJVzPRF9rk0pTjU7VE/c=@lists.linux.dev
X-Gm-Message-State: AB4q+uEnYMimMRzw677/MFVInopEAZfYP2P5FiEnANk0mpuevjrdiik9
	S7yccrfp6ORb0MRI7IqhN8GVkeOaXHgZ9kfySSOQIAVPlHxCdaKOZqJ+
X-Gm-Gg: AZFdTZd1JGlBOT3dKm1QS9j21jsQKX2nljRCFXn/oJaoIDubba/mLuwJaogyzffhBoW
	YkV+EwLtOZuPqOpV514eHsBiwZWJyQ/prfo6FMY4tlUuuDhlx7UAkg8Vu2NcV97g5E/ukZorDMd
	+uveHfuWwLmFEImnuBg0fZ8OFt+paJgTMrBjQVAcbREK1qTcXEDX/30MnW6x4ncj+boDK3m2e0v
	8OasVOD6jN9ZoHRpcVH+WvJ5SkL2FPTeLedPVHjhP5YwVUpNC1H9tDwrA254HoXBNquGsg0/xoe
	5eIM8m8IGZ6Y9F4WoGWZ94/DT1BD0kB7AxzSeMNyvU6fzHQoYOqpJyNnuxk8qgWNDauXGmZg2Wo
	GQ9tl7z4c7mu4gpnhvO9ZSuftHum7vPOWtOPu4E4JDNIcLdm2FcnGf0tDgWR8tTK00Ywq1Xn6Rj
	qehBKz4hrRqTmo/ZDeWo8MuU3va3gvQbqwAeEEGqTXcX+JeB1lHZ0wjKT/FRK2SyxXT7lZglva2
	qSf7yJfs+4S+du7q82tEcJC3lA7+SqV/M9cM7slMD2RzyDzArZrEjnr0luzfhsi5tBM2i99fgqT
	qgORwzU9F9Zp5X7D2pzhsBNWApli6Djuy4ZIuR0AacO6PlEkBeaX+kUkoYGEavwLog43bAxmHL3
	QcQwmHgzdAWNQMg==
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr380434625e9.19.1798873934640;
        Fri, 01 Jan 2027 23:12:14 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:14 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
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
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 1/4] KVM: arm64: timer: Don't report an unexpired timer as expired
Date: Sat,  2 Jan 2027 12:11:55 +0500
Message-ID: <20270102071158.347246-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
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

kvm_counter_compute_delta() returns the time left before a guest
deadline in ns, and 0 means that the timer has expired:
kvm_hrtimer_expire() raises the interrupt, read_timer_ctl() sets
ISTATUS, and kvm_bg_timer_expire() wakes the vCPU.

cyclecounter_cyc2ns() multiplies the distance by mult in 64 bits. When
the deadline is further than 2^(64 - shift) ns away (about 37 minutes
with a 1GHz counter), such as an all-ones CVAL, the product wraps and
the result is the remaining time modulo that period. This is only ever
too short, and the callers cope by checking the deadline again and
rearming the timer. But it is 0 when the distance is a multiple of the
period, and the timer is then taken for expired. With a 1GHz counter
and an all-ones CVAL this happens for one counter tick every 2^41
ticks.

Do the conversion in 128 bits, so that it cannot wrap, and keep the
fractional ns carried in ns_frac as before. Limit the result to
S64_MAX, and make soft_timer_start() saturate when it adds the delay to
the current time: an all-ones CVAL is further away than a ktime_t can
hold. A result that did not wrap is unchanged.

Fixes: 1c5631c73fc2 ("KVM: arm/arm64: Handle forward time correction gracefully")
Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..942720e 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -198,7 +198,7 @@ static inline bool userspace_irqchip(struct kvm *kvm)
 
 static void soft_timer_start(struct hrtimer *hrt, u64 ns)
 {
-	hrtimer_start(hrt, ktime_add_ns(ktime_get(), ns),
+	hrtimer_start(hrt, ktime_add_safe(ktime_get(), ns_to_ktime(ns)),
 		      HRTIMER_MODE_ABS_HARD);
 }
 
@@ -239,19 +239,32 @@ static irqreturn_t kvm_arch_timer_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+/* A copy of cyclecounter_cyc2ns() that cannot wrap, using 128bit math */
+static u128 cyclecounter_cyc2ns_u128(const struct cyclecounter *cc,
+				     u64 cycles, u64 mask, u64 *frac)
+{
+	u128 ns = cycles;
+
+	ns = (ns * cc->mult) + *frac;
+	*frac = ns & mask;
+	return ns >> cc->shift;
+}
+
 static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 				     u64 val)
 {
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
 	if (now < val) {
-		u64 ns;
+		u128 ns;
+
+		ns = cyclecounter_cyc2ns_u128(timecounter->cc,
+					      val - now,
+					      timecounter->mask,
+					      &timer_ctx->ns_frac);
 
-		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
-					 timecounter->mask,
-					 &timer_ctx->ns_frac);
-		return ns;
+		/* Cap the delta to the largest ns range we handle */
+		return (u64)min_t(u128, ns, S64_MAX);
 	}
 
 	return 0;
-- 
2.43.0

