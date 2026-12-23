Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998218;
	b=KjJkjyAoj//z+/0kvEWhErtsFkAtITPJ4wCFaxfEnRzpnxDg63Xe3IduD0lThmZxK/sR
	 6WtvLys65c8QhJIF7LbAAG6yAiEsF1LlAbfN7vk6Ak8RpvodRdWGizuKGv1H/EWprIz1G
	 iDGIeebjXYT1ntASR0HaqD25Lbt1Gl1k5V6Tc3CgTxz9XS2u3edkohNL/kCUjajASuwfR
	 RX1sMLGZlvshPtulEW6F/zixrbCvF7mycQyxdPJWyB7oEcCJIyDVAPVMPUI6Fyx4hDJX/
	 o/QjpH4Q7lKQ47Bqee6c9pMORCmYCclauaCuoJPd2CHeMTyGAoSOGSEuqyEiTuK3FLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MUFA5PAYQn0Z4QKjW6H/8ZDaNVv0NGlcFt3gdSLaMt4=;
	b=qQ0JhCCdJi1dH+irtOzaUEYHl8mjNG26Rup30R5GIF0DE4Zm4MbGaZn3zWqQBoaFVm4Y
	 CUWceCy57HBJ1HHIFDe4HZZTIKlkRVk9ZTZ2PjOG80IZyuDjj+8NFbS5ewauL6hY/pmWK
	 LycIt3qbr+fu/xca+pvZJ0PUWf7tYx9IkjrdiMQr34t6H5qu+r2XW6EKOkGq3/oFTr+GY
	 qb4j9vu7nxXL/xqroOgIxcplzu/2ZbA81sRPyQQDhj55GDGfMKK5yZNivaPBy5y63ZNpe
	 89JbQQlpXXCVh0zh+5AJW0Y7vV44jZNRr9yunuK6Q7DMK1iUBdSEx/uS/vhpXic2zOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJECscdC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72C8606A31A;
	Wed, 23 Dec 2026 03:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJECscdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8911F000D9;
	Wed, 23 Dec 2026 03:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998217;
	bh=MUFA5PAYQn0Z4QKjW6H/8ZDaNVv0NGlcFt3gdSLaMt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lJECscdCSOlirbh3g1CN/1YA2HqeQj51YnSoDXB4tt5A3/77hYvfGjwLUxv5nnnYr
	 1tYg7LCowpAsmX3uqA00/cZhNJvOLfQUXC/nvduFozN5pUdZgvGssTwsptd9LkkfZk
	 Jy2Und1Mjlu94wpr2ZXJHqBMTNxb8tTVG5fAnnLYU7/bRvz+jNJtmZu7Gr3g0MK6sA
	 Yu3PQ3d0v0DICQ2hLkoLhuj37E+PNhnsmhyGzkVFgI8UQWWwZM0aGzCiaAZzNlBh3w
	 y+CO45diT9INmAHGseVSZ/lQTaZbi5+86oFq5dwlZejbJig/j+3exZXFXkWgFmqxs6
	 9UQp0UJHp/4tA==
Message-ID: <sashiko-outbox-285426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 06/86] KVM: arm64: pvm: Install EL1 vectors around
 the PVM guest run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-7-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-7-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 03:56:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pvm: host kernel remains mapped at EL0 when KPTI is
  enabled
--

commit f0c4274970a2da1ed0a2e15545ed358e23f0d612
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Install EL1 vectors around the PVM guest run

This commit installs the per-CPU KVM vector in VBAR_EL1 when entering a PVM
guest in the VHE run loop, selects __pvm_guest_enter() for PVM mode, and
restores the host vectors on exit.

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index 2178bdd5da053..8d6c4e509cc51 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c
> @@ -120,6 +120,11 @@ static void __activate_traps(struct kvm_vcpu *vcpu)
>  {
>  	u64 val;
> =20
> +	if (is_pvm_mode()) {
> +		write_sysreg(__this_cpu_read(kvm_hyp_vector), vbar_el1);
> +		return;
> +	}
> +
>  	___activate_traps(vcpu, __compute_hcr(vcpu));
> =20
>  	if (has_cntpoff()) {
> @@ -152,6 +157,13 @@ static void __deactivate_traps(struct kvm_vcpu *vcpu)
>  {
>  	const char *host_vectors =3D vectors;
> =20
> +	if (is_pvm_mode()) {
> +		if (!arm64_kernel_unmapped_at_el0())
> +			host_vectors =3D __this_cpu_read(this_cpu_vector);
> +		write_sysreg(host_vectors, vbar_el1);
> +		return;
> +	}
> +
>  	___deactivate_traps(vcpu);
> =20
>  	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);

[Severity: Low]
Does this bypass KPTI isolation when arm64_kernel_unmapped_at_el0() is
active?

__activate_traps() installs full-kernel-VA kvm_hyp_vector into VBAR_EL1
instead of a KPTI trampoline, and __deactivate_traps() handles KPTI
hosts on exit.  Since PVM runs untrusted guests at physical EL0 with
host kernel mappings still in TTBR1_EL1, this bypasses KPTI isolation.

Should PVM either reject KPTI hosts in kvm_arm_init_pvm() or switch
through a KPTI trampoline that unmaps the host kernel before guest
entry?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D6
