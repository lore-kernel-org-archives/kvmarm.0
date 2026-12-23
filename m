Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999772;
	b=CbFi3XdPkUtY5/Im8MeQ03IMA+Y0nyr8ImG7LnT8UA/stnGQKfKEN5UebAz19tF4mAzC
	 2DVGSaIPDtzR1jIkDX+EhI9sUdvWBn2Sh29V1KSlphMpWJCFekg9wja6Am1/B1Ep4o1lO
	 Oq/t+6BRGTVi1NmbLc0ftY7EZUKIn5egxQOO4c9/Q6xAZ2Evue6fGVoO8VR6vUtQ/QWxf
	 9jWvX+l+D6Zob/sip9hH7tIc5fWxYSczXfy/I2Rm41seNkc/Mbzd/sa7AQkL6LoAMEza8
	 oVYGtShvYrcBmo8DJTAHBD/a431U7FaaJJlIlVGsriLC5dG9Zr3BAzEwlpKMyNKkdmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mrklfGrherQencOppngvqLjKe4I994VhZRL3uYZfnDc=;
	b=QNus5aknEjPHf04a2fvwnmIcdDY/zLNDaOHsjTxhPeC0ydKi7nV6nJbHwkagLIo5GJBS
	 e2MbVQnx2Y8eViGRmEUkjhc5zCUWLYjRs+4W7ifm94KzuL3ZTetgBfMCTGK2e7dPBVYbW
	 HECLPY8O5YtpT8APUTxfebTsy3EIHCIGsDcYkm4DqEArJWYznqHYhip5QC9acuMkId+qF
	 Prh7Kf/k0YjzPiDnzeyFOd0OvLoUfTKIwLh3qTu5gGPA1wrPSaGIFWuggElGp7qTXCZ9+
	 PeN0gC2FpvlRtBx96CUtVst5cJkWfq+w90lurlJDTRCoWUiPeitFREQ2f3wJWCwjZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BikfgeAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43AD606A31A;
	Wed, 23 Dec 2026 04:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BikfgeAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AD801F000D9;
	Wed, 23 Dec 2026 04:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999772;
	bh=mrklfGrherQencOppngvqLjKe4I994VhZRL3uYZfnDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BikfgeAtKYBKEXzwmLCJ+xafcLB13Jx7Qx+gfpaM4O81IrJCVjLsgvsfysnHdBnX6
	 a2l6SNqD085OqUVtpvjRUh4Lk2V5c0RWWsib/KS9yv9komWlCIxwfRNZH/MpH0EQTE
	 9A+d6VEK01/xMgKKHLG3ljC/OecqktOwFnhWDlMkJ11dXW2iGo1uqXjwMrpIqx+qrc
	 HJpu0ddeULaiLr73cv4Yns0tcUO0sWZdecXcdGn3DL9NC97Jtt7jkSSgKgUrU3sD53
	 ezCOGegBVbbHtVoNwZdjqYEeG5SEoRoRwomsuq3n11QYIqY4zP9v3T8lYIPoB2Qsoi
	 FUladrIttEJbg==
Message-ID: <sashiko-outbox-285481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 49/86] KVM: arm64: Add CONFIG_KVM_PVM to reserve the
 last TTBR1 PGD entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-50-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-50-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:22:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: missing __always_inline on
  kvm_pvm_is_configured()
- [Low] arm64: memory.h: KERNEL_VA_END uses C-only (0UL) instead of
  UL(0)
--

commit 2bde9f87d38f844cf947938d93f1b7ecec0d3425
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: Add CONFIG_KVM_PVM to reserve the last TTBR1 PGD entry

This commit adds CONFIG_KVM_PVM to reserve the highest 512 GiB of the
48-bit TTBR1 address space for PVM guest kernel mappings by shifting
vmemmap, PCI I/O, and fixmap down, and gates kvm_pvm_is_available on it.

> diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/mem=
ory.h
> index a2b7a33966ff1..9f76f0037c061 100644
> --- a/arch/arm64/include/asm/memory.h
> +++ b/arch/arm64/include/asm/memory.h
> @@ -47,11 +47,21 @@
>  #define MODULES_END		(MODULES_VADDR + MODULES_VSIZE)
>  #define MODULES_VADDR		(_PAGE_END(VA_BITS_MIN))
>  #define MODULES_VSIZE		(SZ_2G)
> +/*
> + * PVM installs guest kernel mappings in the highest 512 GiB of TTBR1.
> + * Keep host mappings out of that window, including the fixmap aliases.
> + */
> +#ifdef CONFIG_KVM_PVM
> +#define KERNEL_VA_END		(-(UL(1) << 39))
> +#else
> +#define KERNEL_VA_END		(0UL)
> +#endif
> +
>  #define VMEMMAP_START		(VMEMMAP_END - VMEMMAP_SIZE)
> -#define VMEMMAP_END		(-UL(SZ_1G))
> +#define VMEMMAP_END		(KERNEL_VA_END - SZ_1G)
>  #define PCI_IO_START		(VMEMMAP_END + SZ_8M)
>  #define PCI_IO_END		(PCI_IO_START + PCI_IO_SIZE)
> -#define FIXADDR_TOP		(-UL(SZ_8M))
> +#define FIXADDR_TOP		(KERNEL_VA_END - SZ_8M)
> =20
>  #if VA_BITS > 48
>  #ifdef CONFIG_ARM64_16K_PAGES

[Severity: Low]
Should KERNEL_VA_END use UL(0) instead of (0UL) in the #else branch?

This section of asm/memory.h is included by assembly files and linker
scripts.  Using a raw C suffix makes KERNEL_VA_END and derived constants
like VMEMMAP_END and FIXADDR_TOP invalid under __ASSEMBLER__ when
CONFIG_KVM_PVM is disabled.

> diff --git a/arch/arm64/include/asm/virt.h b/arch/arm64/include/asm/virt.h
> index 9631fd16662c5..e439c1717e6fe 100644
> --- a/arch/arm64/include/asm/virt.h
> +++ b/arch/arm64/include/asm/virt.h
> @@ -176,12 +176,18 @@ static inline bool is_hyp_nvhe(void)
>  	return is_hyp_mode_available() && !is_kernel_in_hyp_mode();
>  }
> =20
> +static inline bool kvm_pvm_is_configured(void)
> +{
> +	return IS_ENABLED(CONFIG_KVM_PVM);
> +}
> +
>  static __always_inline bool is_pvm_mode(void)
>  {
>  	if (is_nvhe_hyp_code())
>  		return false;
> =20
> -	return static_branch_likely(&kvm_pvm_is_available);
> +	return kvm_pvm_is_configured() &&
> +	       static_branch_likely(&kvm_pvm_is_available);
>  }
> =20
>  #endif /* __ASSEMBLER__ */

[Severity: Medium]
Should kvm_pvm_is_configured() be marked __always_inline?

kvm_arm_vcpu_enter_exit() is noinstr and reaches kvm_pvm_is_configured()
via kvm_call_hyp_ret() -> is_pvm_mode() during an RCU extended quiescent
state.  Under CONFIG_KASAN or CONFIG_KCOV, the compiler refuses to inline
a plain static inline helper into a noinstr caller.

An out-of-line call from .noinstr.text runs instrumented code during the
RCU quiescent state and prevents dead-code elimination of
kvm_pvm_is_available, causing a link failure when CONFIG_KVM=3Dy and
CONFIG_KVM_PVM=3Dn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D49
