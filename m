Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290239;
	b=g0c5+OUKZk9B5TimdFTAfP/9W52VxkpSPogaCCUVShWWSrK3txeDcuRNjzri8Je7vI1A
	 liUBC9vy28X3LgAw6bu8bvP0lrrzB/1pY0BjUbQm9cF4BwU4qB3A1ZHFnv5qgN4Tw935H
	 3FSJ2KRcW1HaiPLVvWrMToXo+w5um5HSV7LGmIuNs0L0I7gpygKOBEdJXoDXDBVv5HyKv
	 Szr0iRmj69x1Tkj8p95WK2+KyxG2eI+Njo0win6OECHoTWpVPYQgKFxgp4+XBtZBDVQzP
	 gq6275cFEy2zm5KcGAWITTwmxMn38sYXe86Nf6QzpcFHdZY1TUfgvcQYqBY661c4Kqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
	b=cEfP8k9xZzQp7tl6C9uts8sx7TjF6lcuGttF2ui699SCmEpwjhvERdzImq6+9TxoxW24
	 Q2zB+sQ38X7KY4lWglknHfx/TtFo4daEgrpZa69Te9FHNP6o3f1jOxn3YshRLi0zXKwh6
	 wDpfLBZlTuPZ6B7Dha4HtXQgiCJxNm97G/JAF5Zqwg/q3Hbgq0qrlUKkoHwT28GSDgsK9
	 hAR0UoenS/wIjfdbyo8l7zMKUiFKrK0M3ewGvq6nooaAIzNXhaz/4dkgPRyBMAyTO//pn
	 3zHoXnwEN0laO5Lppy4nJt840IR2nZf83FuVT9uix5dIpiEKaTb5KNGvNz5u/zT41mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH8D3qRq;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54B4606A321
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 23:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54B4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH8D3qRq
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71b16de75bbso170244eaf.2
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 15:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797290238; x=1797895038; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
        b=qH8D3qRqf0TF3mqKkSUENbox7BCjNAfFKxavcsfDmhWwDellqkbgWokISTRHfjD/0l
         cpBVNTQcd+PdPTOM658xpStxSp9woXnaigsjCBvdT6wGzZf9/s+P14kPkgEnfSZtCpOD
         FXTSmnTmXPv9fmaUkOSG/18xQYVgDK6/xtr+WpCLwq4nYvLHgQHwYTw6Mvhn2DxJmnOJ
         fUE5aU+RQue1QDAvSC0VHi0NDSIA+D/VR0DQ6wxCYmLW0XXY4LlVNgK5uO0XhbyDH8YC
         8QW2WzhriUhGCDhTIa2NoJE4hd2KdYZLOQgFhDRQJrUIcXmKpVposaYv99azQXetOreg
         jwAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290238; x=1797895038;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
        b=YLbWmcgLuJDszOK9FE+fL0IhssjuvH0wtI5S0iQV9hW7Q6OZbUK0rbPMY5vIwfqYP6
         OF87EQSL2jpaFq3PvR93lwHsz1zPX8MvLSajpFMx27jk32IEY+xCh7LlFcxFYn8uZs9J
         Squr7iWyoH/Pv0S0Giv3aBMmQ0fbmtXa6wOTId8Vc6RlB+Dftr4sKsIYnrY9kJFnW6XL
         fTKexHmLViQfx6IxKx2okY4nT5cjJxWrBtbZYtozywwgpVmZrz6kXuF/UMMKWduSq4lf
         RvrSnLUAaGrx+AnRJvuTs1I4ClbSUZ5Ln0iWQHmXIolq8q2eSotgg9IF+dF7fZo5kvBR
         LNTw==
X-Forwarded-Encrypted: i=1; AL+hErH2lE0qGMabfAnf2MedhRnT+bYvPsjcnDdXwbtSFwN4hPp7nJrkohj8Qfs6NvrZNENa7heJnfU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/F/MFuQP9qJnK7geScub/0gKRgC0uHRS2Vd/nHFm31Bl6VW42g
	cDPIuczIqyXdI8d7uCV6IPcaDeF6AOt/6D2ApHbE9yeEt+2DhHg7hZxyh9VYLMkbVBFJ3fkvHzC
	jEOBjdCb9XD45iWaGDGXu/pJX/A==
X-Received: from jabha51.prod.google.com ([2002:a05:6638:6bb3:b0:624:483d:4bf1])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e00f:b0:71a:f0b8:5dc7 with SMTP id 006d021491bc7-71df9e9ac26mr208358eaf.8.1797290237426;
 Mon, 14 Dec 2026 15:17:17 -0800 (PST)
Date: Mon, 14 Dec 2026 23:17:16 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214231716.2552730-1-coltonlewis@google.com>
Subject: [PATCH] KVM: arm64: nv: Use FEAT_PAuth2 XOR semantics in kvm_auth_eretax()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With FEAT_PAuth2, pointer authentication signs and authenticates
pointers by XORing the PAC into the upper bits rather than replacing
them. For kernel addresses (bit 55 == 1), a valid signed pointer has
the bitwise inverse of the PAC in the masked bits, while a canonical
address has all ones.

kvm_auth_eretax() checks (pac & mask) == (ptr & mask) unconditionally
before checking for FEAT_PAuth2. On FEAT_PAuth2 hosts, this rejects
legitimate kernel ERETAA/ERETAB returns with an authentication failure
and accepts a forged bitwise-inverted PAC.

When kvm_has_pauth(vcpu->kvm, PAuth2) is true, compute
*elr = ptr ^ (pac & mask) and succeed only if the result matches the
canonical address cptr.

Fixes: 6ccc971ee2c6 ("KVM: arm64: nv: Add emulation for ERETAx instructions")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of arm64 nested
  virtualization code.
- Patch, commit message, and QEMU verification test drafted with Gemini.

Testing:
- Verified under QEMU 11.1.3 TCG (arm64 VHE+NV2, FEAT_PAuth2/FPACCOMBINE,
  CONFIG_PROVE_LOCKING=y, kvm-arm.mode=nested) with KVM selftests
  (hello_el2, nv_vncr_abort, at) and a targeted ERETAA/ERETAB test
  covering valid and forged inverted PACs on bit55=1, bit55=0, TBI1=1
  tagged VAs, and VHE vEL2->vEL2 fast path. Fix not yet tested on
  bare-metal arm64 hardware.

 arch/arm64/kvm/pauth.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/kvm/pauth.c b/arch/arm64/kvm/pauth.c
index bb6c42e780583..299f44deaab12 100644
--- a/arch/arm64/kvm/pauth.c
+++ b/arch/arm64/kvm/pauth.c
@@ -182,6 +182,11 @@ bool kvm_auth_eretax(struct kvm_vcpu *vcpu, u64 *elr)
 
 	pac = compute_pac(vcpu, cptr, ikey);
 
+	if (kvm_has_pauth(vcpu->kvm, PAuth2)) {
+		*elr = ptr ^ (pac & mask);
+		return *elr == cptr;
+	}
+
 	/*
 	 * Slightly deviate from the pseudocode: if we have a PAC
 	 * match with the signed pointer, then it must be good.
@@ -192,15 +197,7 @@ bool kvm_auth_eretax(struct kvm_vcpu *vcpu, u64 *elr)
 		return true;
 	}
 
-	/*
-	 * Authentication failed, corrupt the canonical address if
-	 * PAuth2 isn't implemented, or some XORing if it is.
-	 */
-	if (!kvm_has_pauth(vcpu->kvm, PAuth2))
-		cptr = corrupt_addr(vcpu, cptr);
-	else
-		cptr = ptr ^ (pac & mask);
-
-	*elr = cptr;
+	/* Authentication failed, corrupt the canonical address. */
+	*elr = corrupt_addr(vcpu, cptr);
 	return false;
 }

base-commit: 7cf596e390fba9539a7473e2e2caaf35a1c1cfcc
-- 
2.56.1.987.g2ec0ab4260-goog

