Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622046;
	b=5rEVbFFHZsyRDUwtSoq7JP3VXQ6oLFf8wnhmjQn10piFN6Rm6hJoVboKFMErSU20cbcc
	 dYA46s9eBXV9zFjr+gwwBH9PmYjJFH4Q9FfcsgE0hcpgJ8Mf1N/dNbIvtUdpzlG1ifs47
	 YbB4T910tmE5kN1YPRwEPYGroa5U/1MaZaAbopE33c3WWEnfKRAFb34R0CuG5xJi418Jd
	 KaiIqkaFQ4diHhHMUqO0dJHJsyNIgfAhgEBYt0D4cTzHcQW4t+nqvh+AAPTLC4pMdXDmk
	 yXHA5oijGeHTrM3dYvevuQ5KegC7xWCgb6DZxcFaEVfXqjvcTXqdIfn5K81H6fScL8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
	b=dm2ChEgV4qmGpAYs5eqlCQmKrZOI5N7HMIHO8RrsE+i4bsacwLZkRF2oTYfd1WJMDYmZ
	 aeYaRMs7AjfWGJklhBr8x2399ZWF3WnH+W2j95Y1QwgBLY22apEETvba6MBVx+Zty8JQa
	 Vb6vZsfPIzWha49kFo2qNSUUT3FgKhe2vBO+iwzQ0spBYbMGc+k+AeakL7ufSPdeIJ0Ux
	 m5M9DBVQXg1rDIKEJwuWMPy1yWKMP1OikcGX3/yd9uSRMtDZ2vko5+2B5y7S5Tx0cGrwk
	 tCmbk+g45V9zyjekMEkl6ItIq/xzOKtCklA85RK/+BhXgkcjmC6fj4AknIbgLvJnwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faaEJ6Ab;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0C6606A687
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0C6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faaEJ6Ab
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd84544573so46317355e9.0
        for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 01:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622043; x=1799226843; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=faaEJ6Ab6E+fv9xLcynt3kP6w73ZGBiIHdGJ1JuOqZwtJOLFBckzerIMTNV10Pv+D0
         uXrllod2Jel9mMO/JgXmaCO5vMZHe2TSb9D5eInZzpTC6Wf2alxuLVlOlYLfD/hEWRBE
         BxciT9z0dQhC93jDRBa7LMh8oqskBnoJE+gCP4cO02nznecvBLwbtfNGwtfPXUPxaNv1
         J0whM7rkQxSXr831nnnG+3kKi6P5X8vceXjVtAemQ6ZbmD3ds4CJ8CoAdUvMpjv6O2/V
         d3lfLgAcaY7QnaOTnZpBwtU8ElNFiD0Olsx6AgqnhkoOsSz02mfgkzawBESjAjlgyjOM
         vcTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622043; x=1799226843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=twHYK4cNgAQuEF3LEe0BlK7dIDhLg+oP6MojkeCuL641QH11kBUxeL0k/guVdvgYyV
         AdDbEinzduP6a3o6XtxLSi67ITAAYyyLKkUTMyh+eQFQzvRQIalkVoIzn1okeNP8PACW
         4mvzgXVA23VJI2GHDZCBv/mm2QubrQretdM/kkRvCPq3GGEaIv3yee6OiuUUNHhGslAz
         aHELgr4/VBgRxhOU/n9KywNnWg2Gt01rYfmXywF4kc9HVEKDvAYWCbmbgSLBibgRwSUz
         4LkL3rRYAyVXHz/nDqQs/XvN18++RoYzhkPoMq2HzXiGu+N56lmh68nneQgSMsElE5e2
         mq8w==
X-Forwarded-Encrypted: i=1; AL+hErEFoa7ufyXsELrLuohpWt6Smo8OYxbYK2pUFYGVtOIyK5uQyCBCpKHs3TytgmTCu4g/E9eFac4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEkSaRLb42Crl6aXZYslP1PPeds6oskLPxu0C6qJcGohWiD0O9X
	3Azn873Sktk2YAdeh3Vhn6uQc/qgMueGPsLgWgNTSnkG+CkeftZbl+uj
X-Gm-Gg: AZFdTZfLR/jBkLdBXs6haG9h0yuiiMKlYB+wIUSzQMYWZZI64SFmx61A1xFDYAcTVug
	h3b3vTHjOCUA9hbvbtypZ10JGGRo2Jnh2nvvd0Jd676PKcqk5RVAOIfCypQNAbVUwsziAqcBNAY
	njqRnKLjKc5UNBvGywxEkW74El2RmTceflGWi7R7l64rizOQeCYh+OkBnsuAxTZnGQa9Lg2+0R/
	9Epr/8tOMTVz0J4ts8AxWKNliNu7zlaOYI68Zty7d8m+OIKIbV0e8O/9MYBC1Kh81V55mu1ABNd
	4w9vAAwY9zhmCRsVLaqX/eDtqw/S8a20BsRWxhoMX6gJ9TXC7cJM++Or9uSgwLnqoDvHJ5enh2t
	EGsWYwus9sl5KXYS9mh6DmN+rNms94LJUkcOzR/ndlo7tX2gYVznhsx5MGfLM0/JIUskaePkCmN
	tK0o544y2ktfd5fv64lxNNn25FyMVsUKn58mPIoPbm016mIyOXGjNAuxfnn0PbmamQzDlsZfcK8
	6mJ1+LycJpCMSDUUIoD0EjYxDA4CRIeHLPBAi3mjFKbIoW9MUYBwAfrSuHlAp74GKr8XS6GgW2J
	uS6+KzXN+8Bopp3m1ajS6ujHXKOV3IgE+ZJR4aIZBFX3mPyJRJfXJb/1Po96C6gdZlWKudVZ4n5
	2O0z6VbcRBP6CDZylaZ7+euX7UhW+JawdKJM=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr380768115e9.15.1798622043467;
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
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
Subject: [PATCH v3 1/4] KVM: arm64: timer: Don't report an unexpired timer as expired
Date: Wed, 30 Dec 2026 14:13:44 +0500
Message-ID: <20261230091347.346701-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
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

Without a wrap, a distance of 2^32 cycles or more cannot convert to 0
ns, so a 0 for such a distance is a wrap. Return the longest delay
cyc2ns() can express instead. The timer then fires early, as it already
does for any other far away deadline, and the callers check again. Every
other result, and the fractional ns carried in ns_frac, is unchanged.

Fixes: 1c5631c73fc2 ("KVM: arm/arm64: Handle forward time correction gracefully")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..f18c0f1 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -245,12 +245,27 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
 	if (now < val) {
+		u64 cycles = val - now;
 		u64 ns;
 
 		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
+					 cycles,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
+
+		/*
+		 * 0 means "expired", but cyc2ns() can also return 0 for a
+		 * timer that is far from its deadline: it multiplies in 64
+		 * bits, and the product wraps for a very distant deadline.
+		 *
+		 * A distance of 2^32 cycles or more cannot convert to 0 ns
+		 * otherwise, so 0 here is a wrap. Return the longest delay
+		 * cyc2ns() can express instead. It is shorter than needed,
+		 * but the callers check again when it expires.
+		 */
+		if (ns == 0 && (cycles >> 32))
+			ns = U64_MAX >> timecounter->cc->shift;
+
 		return ns;
 	}
 
-- 
2.43.0

