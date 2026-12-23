Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998744;
	b=ifGei/BHa2DzWtywdSsXv+jPoNioX4SLf1kuWuH+WgAM2PL3q0QlkJDbyYqWtS8o9qyT
	 z9iIojuYxdKYGOCh+uGA/JP9zaRHyu9/MsZynUNDtLsO0XyeZqhfo6CY8Ub9yKC1YYqCB
	 VCgJSdKUP25HzbekMZMx0nXNkeQQeyy+NN4jna329kU+EGLp62RJFul+C26a2wu1PTSOy
	 uFZc121ehdyzMet1PHWnMGK1Ta9tcWUjLxZ2n9qalsxnZO/hBcu4CmL0eTbPjNAb/mmLM
	 O7lw4FVo9A+VMT6lp7gy73LLuhMUwmyOWgl6NIB3yfMTUiCdYlsfn/ZVTj+3mGWhzRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VRqF9QRvKSlfY9a+hP1/3SmJFZLbwMUzi2n9/zusjDc=;
	b=FIgo8yueNX7cZc7By9KGxAAeP/oBlitlQ9hANXH56qBCe+ZqkCfl1weKRUAeGJ+J8xsb
	 CC9/QwPt3X7Z1GXakPm8rxGPR7aTA2IgB4CdIVnthA3eCerhMgEQK708dRQRwxp4T+ne1
	 NmFdlmghbrYzo1mYeATuQBB5SKR/WzF6MwQcic6bg2M6uBC9REj9xCMGpORTrdAm0eVo4
	 fgsu+9bNWbBNHtiH2slEVkVyVrseDTNquMqUlltmN5ayiQfVdZ9jBXOim1Nfa8dYelMF6
	 GbRnbr5eIgPoYcLr5ahagLzJDbauocjHIjDAiY4gRLdMkZbKC83ChpW8sru3iW4FHFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2eH7uy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54731606A31A;
	Wed, 23 Dec 2026 04:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2eH7uy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EC41F000D9;
	Wed, 23 Dec 2026 04:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998744;
	bh=VRqF9QRvKSlfY9a+hP1/3SmJFZLbwMUzi2n9/zusjDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h2eH7uy21YBOwmNp86z9A9Abjm8Fj8R+64iL/5tVTfbhLtkXBk9trUUMC+DBSi8EP
	 tPrVInefdpdACjeAFxLUrLEQM/nZNWxfRAQC0zoabOrVjaMj2CZ+AF2MICY7VFvodz
	 DZ6EOFNVjAhvW9oFkAOzVs7IKbeg9vLHjkOm+68F05H6d9lF2o9cIsPIwjnbWBlGlQ
	 aaNivxgC38GFLVc3+H3qmu6E7Jb4VonRWQKu+31RuUZMaMlUL8JC/us9OIWe28Y/Ct
	 OMpaJFv4f/CWRmAWmp2tXCKMn7q/eWTdx3G4tuUrJOerEImWWuapo3uQcnHZsn4uck
	 Y8PAxplhyst0w==
Message-ID: <sashiko-outbox-285434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 24/86] KVM: arm64: pvm: Emulate CurrentEL, SPSel and
 SP_EL0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-25-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-25-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:05:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: vcpu_sp() duplicates existing vcpu_sp_el0() helper
--

commit 9f35407081b7cfd80a8d331d5213d8f27cbf14de
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate CurrentEL, SPSel and SP_EL0

This commit emulates CurrentEL, SPSel, and SP_EL0 for PVM guests by
returning EL1 for CurrentEL, reporting SPSel as 1 while injecting an
undefined instruction exception on attempts to select SP_EL0, and backing
SP_EL0 with the vCPU register context.

> diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/as=
m/kvm_emulate.h
> index ded6bd7ce40b2..549b035b9c78d 100644
> --- a/arch/arm64/include/asm/kvm_emulate.h
> +++ b/arch/arm64/include/asm/kvm_emulate.h
> @@ -250,6 +250,11 @@ static __always_inline void kvm_write_guest_pstate(u=
64 pstate)
>  	write_sysreg_el2(pstate, SYS_SPSR);
>  }
> =20
> +static __always_inline unsigned long *vcpu_sp(const struct kvm_vcpu *vcp=
u)
> +{
> +	return (unsigned long *)&vcpu->arch.ctxt.regs.sp;
> +}
> +
>  static __always_inline bool vcpu_mode_is_32bit(const struct kvm_vcpu *vc=
pu)
>  {
>  	return !!(*vcpu_cpsr(vcpu) & PSR_MODE32_BIT);

[Severity: Low]
Does vcpu_sp() duplicate the existing vcpu_sp_el0() helper earlier in this
header?  vcpu_sp_el0() already returns &vcpu->arch.ctxt.regs.sp alongside
vcpu_sp_el1() without casting away const, and access_sp_el0() takes a
non-const struct kvm_vcpu * so it can call vcpu_sp_el0(vcpu) directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D24
