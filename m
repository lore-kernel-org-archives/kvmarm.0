Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998064;
	b=rSOVfHUfHM1OomW8qf3RXJtGqFGKsalg7oT412WS4E0NiFJcLjCXXyc7Hq/pet10i9OR
	 cONOB5QtCFVQuoER7SLoXpeQJUKLSSXaU1Fui3W9zlCW2vZG6XzfEsrffBBXAxxFhX0ft
	 CWSvIt7Ei2Q9piXdwwC1x0qVJz5sV/Xnt2EYqwXHwE9VOxpVO5mpsFhhmv8eFPwEsW0X+
	 TVUeZRr2h6B4ndZKONOn05HOuHUIGCwXGDFfWZ/KskeiyXNVix/FjBgZqc4U6oYE0WysD
	 j734GrB8PoDCVnlETwqSeLkiAWIXTph+PZX+cSSxC0/9NcX+Uv2bgX5rHRUPFwI7QUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cCuZTRSpvRWYykLAkGgNITt3M3ogLGygA4ZPwTcq5tw=;
	b=UExSGE6ihV1/MIVAY8sWKDhp61RDGYZXfo90Xu2zs1zAyoRmAYY6zispGlA102ElreCR
	 vQeGf+nZpjDcrFZLSPdfKK7N2oPKIIr200unldFY5p5OXW747ZKWuTKpAFvOZT566b0iH
	 jdBQ7hppmdFqcT7fVhylTW75bzZDmGvoMIBvkAbc92HOvybOpWJ/gqSt80IIf2l3f+c0t
	 TMMbTTaQXFSMkJFQVmouN+VQ0zjVy6kcE3uTSSQxsxVgM+qPM0MJ1zyOrPvZ7V608WrzZ
	 pLq9luInA+K80gbaUuFTxNsUJJCeJe39PoRKqzfW5xiP1ZEl0Wt7w+Mz4PeR+YqzaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utrop3q6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71CA606A31A;
	Wed, 23 Dec 2026 03:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utrop3q6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB9E1F000D9;
	Wed, 23 Dec 2026 03:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998064;
	bh=cCuZTRSpvRWYykLAkGgNITt3M3ogLGygA4ZPwTcq5tw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Utrop3q6mNKO4HXIvjAV4uOizGr96aIv1CQ9IhL4kdg3LpHhnJRp6h5pJJT4u4tZO
	 t15C4bhqoUi/Q3CdXorGzRPYcRkue9mdyaxl3IrMRf/MROX2Ma1FHLr8S9oJB2AAkW
	 3WPVQdSP3ity0MuG/TqXyTUMfYxHDZCG4v/pcpxH378KKKHuUONBlCrSicyyJcszw9
	 FeXpgpLdYwT1EEMKqz3JTiACcGYGaFIb8FJ2Db7xh67MFKYs7Xk3BSOphFKrJNw/zm
	 t9RkZPqUOaekb6fVNQIOgHfy15Ya6vE/S4Ka1nLPVzke/KjCxEMgm+aLTWSiugE4c1
	 EaQGzy209BNeA==
Message-ID: <sashiko-outbox-285414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 03/86] KVM: arm64: pvm: Add guest context-switch
 assembly for EL1 hosts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-4-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-4-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 03:54:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pvm: no SW_TTBR0_PAN or ARM64_HAS_PAN check on EL1
  exit
--

commit 9e14c949b261075d8abcf1f9f5722d7456478dfc
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Add guest context-switch assembly for EL1 hosts

This commit adds __pvm_guest_enter() and its normal and panic exit
handlers in pvm-switch.S for switching PVM guests at EL1, including RAS
and non-RAS SError handling and kprobe exclusions.

> diff --git a/arch/arm64/kvm/hyp/pvm-switch.S b/arch/arm64/kvm/hyp/pvm-swi=
tch.S
> new file mode 100644
> index 0000000000000..2ddcc17f3310c
> --- /dev/null
> +++ b/arch/arm64/kvm/hyp/pvm-switch.S

[ ... ]

> +SYM_INNER_LABEL(__pvm_guest_exit_panic, SYM_L_GLOBAL)
> +	/*
> +	 * The vector has already unwound its frame. The normal guest exit
> +	 * expects x0/x1 on the stack, so restore the host registers here.
> +	 */
> +	get_loaded_vcpu x0, x1
> +	cbz	x0, 1f
> +	ALTERNATIVE(nop, SET_PSTATE_PAN(1), ARM64_HAS_PAN)
> +	restore_sp_el0 x1, x2
> +	restore_callee_saved_regs x1
> +	set_loaded_vcpu xzr, x1, x2
> +1:	b	hyp_panic
> +
> +SYM_INNER_LABEL(__pvm_guest_exit, SYM_L_GLOBAL)
> +	/* x0: exit code, x1: vcpu; guest x0-x1 are on the host stack. */
> +	add	x1, x1, #VCPU_CONTEXT
> +	ALTERNATIVE(nop, SET_PSTATE_PAN(1), ARM64_HAS_PAN)

[Severity: Low]
Can an EL1 PVM host advertising FEAT_E0PD (for example under an outer
hypervisor) run without FEAT_PAN?  This rests on an architecture detail
not confirmed from the kernel source alone.

If so, when ARM64_HAS_PAN is absent (e.g. with CONFIG_ARM64_SW_TTBR0_PAN),
both ALTERNATIVE() sites become a nop.  Guest TTBR0_EL1 mappings then
remain accessible to EL1 across __pvm_guest_exit, fixup_guest_exit(), and
early __pvm_guest_exit_panic until the host stage-1 tables are restored.

Requiring ARM64_HAS_PAN during PVM initialization would close this gap
cleanly, since __uaccess_ttbr0_disable cannot be used verbatim while PVM's
shadow TTBR1_EL1 is active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D3
