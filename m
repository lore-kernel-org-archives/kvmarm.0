Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028528;
	b=0hyT5scTsvC2DNe3qXUIGn8RWOlERCGMCHJ8dWBkRsYbRn33Iep/ubVu5ui/lcJ+lUNF
	 urLpv48xgMxgP8DSC7e8Z2SyqibQSd9PiFUJ7flBzCSMZ3qBSjLy3paHuOAuS2s9jMK7c
	 PVMohz/IbCStjx9xJjFbl3bLzJU8i0qhmMFEhzTMLjdsIUWic/qWCs15KjF2E4Wk2FxqX
	 fL24Gk1n+JrBO8gD+pWMOhCBc2lKvjnTFOMZCVX+X8TRQS3CvKzxpHmCPyWSm9UAYML1u
	 jQx79lL8SikItaBcYdiuKPGG1bo4fK8APmZS3MAc06rjV6kyL5jlkvNu6LdTdKthMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=;
	b=Z4BgksajW6Ox5KY1+I5DtuFLScL5dWjKeABTOUGSBJWUoX7aRbJUzTXL+BMk8+PaeDZK
	 L9h6LmEiVi+EEJpspxb3Xm3cc11+HP4ma106q4rp5RFpg6VvQmLr8hJkn/IuiJsiSkn1H
	 ZBrsOLmVWNlfDv93jPkRNIhXOdyhIIFDFmazr0BrdQJUmKCkaM0eHZoKpaAyr6JgPx5VB
	 tOBz2eAYCvksZWG3u3HDy4fCSeUR94svQgDkKKhGJXC9kdS94nzTUbSVPF3JY/o2wdT2/
	 QgLsdo+CNiaqJQ0pjZ5vRMQY9fwF4R4FagsP5JbpzWwfnBvwVzaO8qUKKqTy33PEfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=IcyZIwbI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDBB606A6B6
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDBB606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=IcyZIwbI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so96304605e9.2
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028524; x=1796633324; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=;
        b=IcyZIwbIKZsB4slZTNuBussP3FmfKn5SKhFHwM4XL6NBoB6ql00pn9nf1dsbM1QhEs
         Dr5lMdcWOuwQPfT0rzo+a+DL0m3Jl611ivdniTQ9yrQK/gPay2SIT3Sq0bBqIrkJtwux
         DMRVF6SUfkEuZevLWxxXeSTWzas/wLvGEC0l8+JtUQLDRB0a9pLyAJz8thlwXmFfbcUY
         qHk90167JUflSsHRj7IJahofS/cYJexGKHgpq7kGfSjc5Z3p+NZWTp0lsABkRG9EBNHW
         ZuXuUp7ig3dRMugym7zOdoXwImxDL4/LC+59e78mmNB0zLYWQxgaHuYrnZhdPrDhnm7p
         Xf/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028524; x=1796633324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=;
        b=SrVL0uhSjqpmD+tcF51XIiUrXG/EKNdqdt0cNwnRKAj/+ufgLd+mnKpxY4/ipupMqh
         fi6EnaWHBfxjkatfGS3hyB2OeaJJQ2fem/Im7GByDwyNmRagEErTckBmPXhFhRdiWw5z
         M4ieTast3b4IUMd9OnyB8OlYeJpK9kqhHJkCq8l64pEpjngbxsa/LiapcLsiMXh9IDsB
         swzKJvw3+EpH8yTnO4mxfHFCnu2whQnUvVVT+r9O89cvPz2YsSVcsHkbK69Ck2FnMxY/
         h9FLgNt9HV9+Hj7NbhlvKBdKcR614koFCdYr47YdU4u0c7O9EIClZBezMdQ9qndhexo4
         +xiA==
X-Forwarded-Encrypted: i=1; AL+hErEsJvmiVtLmGM/iM3Wne2wScXFcGvZRiMXh+gZUVOOY1kdRkOYAuYirL0R9QhmBK5Q7dDDMbFc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ClNyhz2s5Tkk96ZDx3ZOlpU12cDRps8Xu6QxeIY1NRKl5QWP5
	/nABXWnBAZXBIQsQwwwJKRMDHIVDVpFThhOTx0o7P48vyM+1xVsHSId2k//dXo/Mqg4=
X-Gm-Gg: AZFdTZcFQQ+j104IaBVO9kQ2mwRjMhTarrVKd4hbapNBPHKL2uThex6CdlWxwasQrRP
	y5Wm1CBMuKGC6wCa74+kE+zxA5DSV9pL2nV+I86ospFouOsIbn1h0eW1oAcF1bNwpd/PlvHnOx0
	rfoVL8AbmhypzcC1/Z742TOldS8DnBkyNq2qLsYe7uu14f/23ykG0TZ89noVcJClZ9327FYTL2p
	Klm0DLQoNvk1mVjBi04svEJyFAv8gPV2Zc1/12Q743oDoL37USgAFq8XPjek7eoTQBdIKOcwEhy
	7QDyDqdHqhiQweFtsNwS6fV+MSQjpb+VwNwJAZsT/SAemwHjAQZ70cv/ikckzo0fBYBxjyo8X8d
	unQ6okH9ldtY46V+K8/hiIaYt3blafixTyvPDQUV/mKW1KfzuULSbkOOLNhZcJMSnuVhMNqi3yV
	siGsEiEzemzgCaJCbdzUoGiqtSihF9ayUVJLfzew98iUnn6NGK60pz0YvZ69UT1bUoSLfcR8Ryk
	sdJQPLQbedF0PLWhJsNA5AssTVrQqaJunqCR11oJQPjqSBgIw+1G807TRshPCf1uxGM1IsAc00R
	qeCG9WD+WDWqNYXHuKA=
X-Received: by 2002:a05:600c:5246:b0:4bb:60ba:49e0 with SMTP id 5b1f17b1804b1-4bb88930707mr690379695e9.26.1796028523703;
        Mon, 30 Nov 2026 00:48:43 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm966400675e9.2.2026.11.30.00.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:43 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:19 +0300
Subject: [PATCH v3 7/9] KVM: arm64: nv: Don't deliver a pending SError to
 the wrong guest
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-7-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

With nested virtualization, when we inject an SError that the guest
has masked, we set the VSE bit in ->hcr_el2 and the CPU delivers it once
the guest unmasks SErrors.  The problem is that the bit stays set when
we switch between L1 and L2, so an SError meant for L2 can be delivered
to L1, and the other way around.

When we switch, clear the VSE bit and set NESTED_SERROR_PENDING instead.

This matches what kvm_nested_sync_hwstate() does after every guest exit.
Then kvm_nested_flush_hwstate() injects the SError again and decides
where it should go in the new context.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: new patch
---
 arch/arm64/kvm/emulate-nested.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index ee71dfc4b861..d1446081fbbf 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2792,6 +2792,18 @@ static u64 kvm_check_illegal_exception_return(struct kvm_vcpu *vcpu, u64 spsr)
 	return spsr;
 }
 
+/*
+ * HCR_EL2.VSE was set for the context we are leaving.  Store the SError
+ * instead, so that kvm_nested_flush_hwstate() routes it in the new context.
+ */
+static void kvm_nested_stash_serror(struct kvm_vcpu *vcpu)
+{
+	if (*vcpu_hcr(vcpu) & HCR_EL2_VSE) {
+		*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
+	}
+}
+
 void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 {
 	u64 spsr, elr, esr;
@@ -2823,6 +2835,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_disable();
 	vcpu_set_flag(vcpu, IN_NESTED_ERET);
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	if (!esr_iss_is_eretax(esr))
 		elr = __vcpu_sys_reg(vcpu, ELR_EL2);
@@ -2909,6 +2922,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	__kvm_adjust_pc(vcpu);
 
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	kvm_inject_el2_exception(vcpu, esr_el2, type);
 

-- 
2.53.0

