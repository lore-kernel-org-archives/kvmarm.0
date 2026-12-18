Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606286;
	b=KzkhOSLlWqxA4cKWnf/XHX9dI5iDlMvXC3r6Ypgm0Uh7XqE/2TJyWX29WWBeBLNNZFkD
	 nmoJkd4JQ6h5M5AdxdLaPkxARUFJi6q8Vtf73x7fBfXuZCh28XGAVfIkCW0BhcNmLaBJO
	 +pCLW+XeS9nIlzp5UlYRKz9kxGhiLrwRgQ3o5c+qgi+pcGieRejNfwfsqOnBSLGswYGAA
	 5JnTCmbXjkBwFpGOwV2avY+aiEEt/cZmcJ6uzznfAiB/eKyxuadeEGoNjeFT/poz5u9jy
	 yw3cSot6oxkVghLe5iRPLz/GO6h/dVG+0FnJubji04ebcL9S6/q49NrgxTPxJ1uNnsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n6lxaU8dWHxmdK/zNnpNTD4LaggJw9aodkhObCiSuKI=;
	b=QEBnyp7ooPRgcrq2Rdp7+jDWFzl9cz+Acsivpz+AAi3x8bBFu0emLoVG7XeTci+xoGDs
	 xQohOyibKYHlq5wr4YloDnKKfcwR9LC+nnx5KmhDPy/P5Gcrn5y8BI/kGcCs/SufNURzw
	 lo4/pfPI8Md+KGTHE3SVttmZVMDwKWiD7Gx1+irOAAuGNMBEqoz6PrFBzra1cV4z/N72K
	 +IYHV5D7LkRjQizNa/XyF33StqZbr7xwvB7IUglZLtBfRtUsew4uMhTAQMvECp3N7WSTl
	 nFJtykXe1SQC/ei5g1wd1GqvwWMGAnlT3ynSqSoVXwed4yQDwrRJTArfxhNah5ZCMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7dHoZoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92387606A686;
	Fri, 18 Dec 2026 15:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7dHoZoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4200D1F000E4;
	Fri, 18 Dec 2026 15:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606286;
	bh=n6lxaU8dWHxmdK/zNnpNTD4LaggJw9aodkhObCiSuKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m7dHoZohGvC+rcr6+xHKcmNmkap2fCprxMYwC1cWD7vFiy4N7id0NVFE9GuxkYrCw
	 +VD3XqrN+z+jufkKuvwoSBwss+MQYQiPtM6HxwKiWGttVkyvhgdeZ05i1zduWJCk9G
	 Y6KqINDo1PCG8D+hPjsepvoWFepY2onfM9jbv/zbhrgJriy8/X2GaLp8+UocyhNXnH
	 g4HNBf+huID8SlrCoAerCFpjhVxtLvO9bLQ4KKgYfEFFIOF5KwBdIEoYvG+gAFzfhb
	 GGOnmZ35Ep1xfrdoYsS0Gn8h7VPvb5FXkJzm+WZWyEXgm6rP5PrZ0efPTTWmRHZZqi
	 uVwjB+6rMIjeg==
Message-ID: <sashiko-outbox-277979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/8] KVM: arm64: Disentangle vgic_{put,load}()'s
 handling of WFI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261218145455.3631025-3-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-3-maz@kernel.org>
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
Date: Fri, 18 Dec 2026 15:04:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: trailing semicolons in kvm_vgic_load() and
  kvm_vgic_put() macros
--

commit be3f51892aa10e14fdb7d094ef774bb69d6ffe6a
Author: Marc Zyngier <maz@kernel.org>

KVM: arm64: Disentangle vgic_{put,load}()'s handling of WFI

This commit moves WFI state tracking out of kvm_vcpu_wfi() and
vgic_v4_load() into __vgic_put() and __vgic_load(), and replaces
kvm_vgic_load() and kvm_vgic_put() with macros in arch/arm64/kvm/vgic/vgic.=
h.

> diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
> index 97fc3bdf520e5..5f90d0288fe86 100644
> --- a/arch/arm64/kvm/vgic/vgic.h
> +++ b/arch/arm64/kvm/vgic/vgic.h
> @@ -536,4 +536,10 @@ static inline bool vgic_supports_direct_irqs(struct =
kvm *kvm)
>  int vgic_its_debug_init(struct kvm_device *dev);
>  void vgic_its_debug_destroy(struct kvm_device *dev);
> =20
> +void __vgic_load(struct kvm_vcpu *vcpu, bool exiting_wfi);
> +void __vgic_put(struct kvm_vcpu *vcpu, bool entering_wfi);
> +
> +#define kvm_vgic_load(v)	__vgic_load(v, false);
> +#define kvm_vgic_put(v)		__vgic_put(v, false);

[Severity: Low]
Should the trailing semicolons be dropped from kvm_vgic_load() and
kvm_vgic_put()?  Keeping them expands each call site to an extra empty
statement and breaks unbraced if/else statements.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218145455.3631=
025-1-maz@kernel.org?part=3D2
