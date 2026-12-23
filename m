Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998841;
	b=WPTORdMkIK0bd3SpahjV5U8kKNn+1WGCgDo6rST+Uvc+bFUAgba0U+Oh5mIUap+YFIRH
	 bYUPVNFTAk22NzwOyGgYSfj92X+zI5Arvv+le04/kJ5DggeK2HUczGVY7qnUeOKo/TgWx
	 pQ7xTKtwwiR2vONj01QogS8ebMG3ZM51F0fuOpicK+Bj9Yw2xR3JrIMR8wic38JDZQBfX
	 7NDIMjc8U/oTqLIhP5eGkTrQiWNxzVR6nT8bDsiLOin4vdSRGu8zS6L4llX7eVD6NUe4m
	 A4rutgVMm6DPGJZfQdhlTJs66IqwHFclbwshyZ2lEywIA37SRXzLpjHC1vRqEzIS3+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SYZEwO3Bi8Yg/FeKAUG0EVoJlbWYxqE4uaJh64JiFn0=;
	b=uqmLn+Dhbqo167PlGQcPmX2M48vgw43HPOnLrUjzk9LoojOMiFiKHRlt8PdY3ZlCMKfS
	 J9enrpmYL//P4iaSu+vvWxlRB0E9tr5THCJRxQXX5VNzI66wd7ib2tpNRqSjwZPyui5u+
	 XG3NaFsL7R1+nNzaegII0UKSX00YQx/0gzEuahEjsvN0fjvf/dpHZ422ktflDme+Z0etE
	 0n5wbVgQbkVFAK/qALUTojyBp9DPAeiCi2PaDvMR8kvqwwV+uHzsv0EMf4tgqtCyCNN9o
	 RhCk8NvRysyam2j+Hi1RB+TsmoFd4XwVMf4NNAb/+M2N78VNjk4xh4JXulUj0Khfw3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LQgyI2m/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AD3606A333;
	Wed, 23 Dec 2026 04:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQgyI2m/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DD641F000D9;
	Wed, 23 Dec 2026 04:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998841;
	bh=SYZEwO3Bi8Yg/FeKAUG0EVoJlbWYxqE4uaJh64JiFn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LQgyI2m/kbnM83dzvn3/9kQxcmFu7XstixBCJuNghTx+WmwCmZ1PTNfhYud4SoUyA
	 1MxFxXkA7GK0rvPnTacgSGyHH5YCdWN5g1cbrf/oDT/IuboLK/NZxxOntSEQVGiNMj
	 LcDI097uVPVH2m20LAYkM5b9hiy12FPe31NhV/nD9p1YRdEcB0CxjJ1TunwdPFaCCE
	 iUPlaOCI1uxqWTuKNy/9/vBRNWk7dvcLnwlglHR/pGjPYUcFp4BpJYS33ghItAZU+a
	 VZgpfDrmVGBLSODqTDC6GWOBSzeLKZWPfkB71Wsy2kavOGDqSSde/XxoEus/sTkfvs
	 eLX6fhe4ZVp9g==
Message-ID: <sashiko-outbox-285440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 23/86] KVM: arm64: pvm: Emulate EL1 exception state
 registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-24-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-24-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:07:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: pvm: access_spsr() only masks BTYPE on SPSR_EL1
  writes
--

commit 63e104c4f0a82ff7bbf218a32243881f7c1f8778
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate EL1 exception state registers

This patch adds PVM sysreg emulation for SPSR_EL1, ELR_EL1, ESR_EL1,
FAR_EL1, and VBAR_EL1, masking SPSR_EL1.BTYPE on guest writes and
VBAR_EL1[10:0] on guest writes and userspace restores.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 35ab7bf4a9c92..24c946149e9d7 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c

[ ... ]

> @@ -2874,10 +2896,13 @@ static bool access_spsr(struct kvm_vcpu *vcpu,
>  			struct sys_reg_params *p,
>  			const struct sys_reg_desc *r)
>  {
> -	if (p->is_write)
> +	if (p->is_write) {
> +		if (is_pvm_mode())
> +			p->regval =3D pvm_sanitize_pstate(p->regval);
>  		__vcpu_assign_sys_reg(vcpu, SPSR_EL1, p->regval);
> -	else
> +	} else {
>  		p->regval =3D __vcpu_sys_reg(vcpu, SPSR_EL1);
> +	}
> =20
>  	return true;
>  }

[Severity: Medium]
Does pvm_sanitize_pstate() leave unsanitized RES0 and hidden-feature bits
in SPSR_EL1 that reach physical SPSR_EL1 on guest entry?

pvm_sanitize_pstate() only clears PSR_BTYPE_MASK, and pvm_to_phys_pstate()
only strips MODE, MODE32, and DAIF before forcing PSR_MODE_EL0t.  After a
guest MSR SPSR_EL1 and emulated ERET, kvm_pvm_emulate_eret() copies the
value into *vcpu_cpsr(vcpu), and guest entry loads it into physical SPSR_EL=
1.

Unlike valid_user_regs() in arch/arm64/kernel/ptrace.c, which strips
SPSR_EL1_AARCH64_RES0_BITS and clears DBG_SPSR_SS before returning to EL0,
fields such as ALLINT, PM, EXLOCK, PACM, UINJ, PAN, UAO, TCO, SS, and RES0
bits remain unmasked even though PVM hides those features from guests.

Whether loading fields like ALLINT, PM, EXLOCK, PACM, UINJ, or SS into
physical SPSR_EL1 on an EL1-to-EL0t ERET affects host interrupt/PMU
delivery or EL0 execution could not be confirmed from the kernel source;
if so, an untrusted PVM guest could interfere with host isolation.

Should pvm_sanitize_pstate() and pvm_to_phys_pstate() restrict guest writes
to an explicit allowlist of exposed, EL0-safe PSTATE fields?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D23
