Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374118;
	b=kGzsM0UFKCKCwZ0h5J0wIsKOgRWnNYYOZXOGygMMl675WSxXaxRTyAQGYzBBdkAT4fcI
	 aT47ZN3UkHH6xvN48c2LYsGcPUeGZigRwkwX4t5j/cLYNPnaBvzLrNgSvtbhBedwH6d0E
	 UasGszvWYaGov1DKUSZfGZpJ96+ng4rtPGDYHcCAi4HJYeh/sSqTSrM3gxchHsrttlJIh
	 z3Gllc2Spl/YxFQjGHNrqodWhZAg+oShk7YUNEox0mYKwXR1jSjPO2Aq3ynGF2CymVzvy
	 RHPOHsU6Cc1YO3yqmp6nV59RK9duMIzKCXcfXflhLMhlHSKSI7N2tio7SNqsP7bbH5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=;
	b=3gELAAjfbZKNYaxTcyqMTE+jfxaTShEpb20ZwK9p0iiorzxJdoqddP0/SBtcV65IUu5u
	 iWMUr5R7TDW25uS8065M5cz7nNmvRAaK5agzzxyIRvI9Jzm7UE9Dh9UCLIL6qoUljCzrS
	 VHBTOgYHhw7GFe3e8mZMXna/AxjATFTwoRQvABNlBme3zYqT8VcJkYhmLXzEGFaDmI4dR
	 v382bhw0vYMJEH+SD/9lP0AGi4B+qEpzTwyKBIBwQ3DH9kwuXn/yB+tatUXPPUKPNbods
	 +c1jWWFFwMbRPVWOuDyp86r92T5vdm+JOru7tbxO4cIyLKPQ3Vx0m7Nvn2lLO3DDn1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ET6idOKE;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB61606A335
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 08:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB61606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ET6idOKE
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so678929f8f.3
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374115; x=1796978915; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=;
        b=ET6idOKE0DwlWPz9mX2VcwcqibfWWGqoCdn4dqJt/+ZbZHIk3rZUDoesqRlvnI/u40
         Z6tQVCwAmS3yAS5inctq5qlpONlfLbHSrPWr6dU2NiG47b+QY3bmQsxRcn93Npfju7Sc
         CJWqvzvG9GQikJ35lEqSYVsPu0SbXGdU2XS6JxXARPpRgW7C3nX30V7r1qbJFT06PJw3
         SFgKnVkx9YBR9C0oziQWgAE9kB4iaBxM1gnrA/605KgGjlWC/7Kz+mFU+K1RQ8isOE12
         dRSHjj21tUzjhJGfSUWtYYyXh/UIstUeyhJxYIkO1n1MwH0l0SMUc20guzN0YARl68Xr
         wxvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374115; x=1796978915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=;
        b=uV3SML7pcOLmp4+mOXq0prth24L0UfS954QhhZC6z18tmB5d++MHdvCxTGMVklBd52
         ioxEPyKbjGLWK4bsH03e5b+T3ls9zjt3BzQ2VfNsNfHDh/Ei0YbPeGY76qg78He2vW91
         p86bAIZBI/Llbcril8jJhMjvGR4WoKdMr8jrkufy+5ofvtBmXedo7bJDl3UFoLztOFis
         bEMafsN9991mAz9/TQ6s/sn0d0dngHX7JFm7DzZ62cyff5b8d7YPmTxYWfg6jRAkkuir
         gET7AadGISelWIM3oaTe6gEAkFZ0t6PFxoESwbSOa02l3OgwX84/MHfD57Y0crEAj6Br
         h8Og==
X-Forwarded-Encrypted: i=1; AL+hErGYxge7MNKitas09Rb7J448OeABvbAitW007Kv3QhSUv/sYYTNefd9/h6fA2Fd8RgSBlnlf+aA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+hwAzTQ/yDQN4eWxwBOb+WrErBaPtfKg+WRXzzq6nUoQBuZwT3
	ArjBh+Z+JjCd3HlRVVfyJt5DS0lKnEuwwpfyAoqoJAcERZ72JsVtshYOPfghhx6O3ZY=
X-Gm-Gg: AZFdTZeMZg8x6WMUUvtUhiIMC/1GTg7D8BFmDoCZC1QJQ/gRxB+xkRF0sjqK0NcGvhD
	Sd2QPtGyVDyvkAN0LeuH7UFdnWE0vysqrTyVCAKQZP6Dvgr9Bm7ZrTdw4jciqOZJCq3xIFVo7Sw
	ZqWbTZ7GG1sL7Q4C5ZrdNnrx6gO8yM9YFek1bq+5A+e+KZPkp3JfnkaIjJjNOI9GazwjbMI7J0Y
	VgtU6rCTR55wN0Cg89iofKd8HSrN62KGd32Un1y3pbVZxAxDFpzoz+y0W5ZsqzSYhc5FAK2QosV
	1pL/g73j41JEoakC1xU2QhEaELsGiWgdgpYj+85uG2oY+w4IvWzDH7epUFWXwqlvttVPibhy7RJ
	xK3XEw35Vm9jMAJT2mE3fnNuLsCZoLAwIUgyBxjyCW0f1uyLlATziZlQqffJbUVsWPR2Jqo4NG9
	gNukMDUYBnVdqNDOemJA8/rnNxXkCOtba7d0tIejCvvGcpzKS6HHTsYBAevOwvoVLViy7XP5b7i
	sMWfqAUhSPziZkjUFT5BxhnWrIrncVoSYPolbOeUE17zWMvbcT327Jn7NYAbVclFpkunL+jXTLa
	jmltLGrt4NI8qrtg07Y=
X-Received: by 2002:a5d:6f1b:0:b0:4a9:760f:1832 with SMTP id ffacd0b85a97d-4d1ec16d4abmr2323035f8f.45.1796374115185;
        Fri, 04 Dec 2026 00:48:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4292008f8f.44.2026.12.04.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:34 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:11 +0300
Subject: [PATCH v4 7/9] KVM: arm64: nv: Don't deliver a pending SError to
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
Message-Id: <20261204-double_exception_v4-v4-7-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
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
v4: no change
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

