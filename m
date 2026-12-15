Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352692;
	b=jAPsK0FA63FfMHUlwghczxgL3bEEsdkPAyfzt/KY520b2BbZXJnDJbM+KCPtKM/vviHa
	 ssW7Bh0xH7gKAnMG+VECLBa5psxOJjEXdBGd0fJQXubM6ILN86zYCylbfc23vmGUYqHnt
	 q7yB4AKJEHOU9Nf32zdQM51YlVKItgpJTpz++nMqP3mfm1kKUg7iGrtzG6Ktr6FpRUWCZ
	 v0vS5r9NDqPqz5XMzt9LyvwmDiS+HYrXVJauswaDEjCzvZCro+0+38p2F1L3iwOsdeUTY
	 w9mEMXd4T7sKWQG2FCPbyUZJmPDJdgfJpnpz6hRAiObbUKzNGByGOXrm7ksUh4jgl5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wCrTJMKU0gAvVhfdV3ybrj7UaifoaZWgh79TcsGw2Uk=;
	b=VmhnHifpsTetLxWAjPXkAnu/Tvl7hRPw4aePfE6swRcxq9SMk1KmEocQx5gZHR2PEwuP
	 +6kdPH9y7EY60/Xub9+ZjHyIpP7j4FY98zGYtxE3IJrLcdN9feFNXgQC+M+bf6Ge49u6K
	 JEz1+D6JevLempGW/besRW1b6iQADI/KPo5V5NWcR/Qh9wAhp7MT09KSvlg19CtASN3bP
	 PI+xieCgUbFeyxZin3YysCkceZFtX80W2VIPE0u5gjw1dcPSVqLUdaHfBB4D7w/0Rdwe4
	 d+eeV85ZN/ukKQpNoqgHlURQR1MS0LCP1BvkLdul7OzAsRVYMU0kt0uaIk/DCLD9iqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvEABsmS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71EA606A31D;
	Tue, 15 Dec 2026 16:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvEABsmS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0481F1F00936;
	Tue, 15 Dec 2026 16:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352692;
	bh=wCrTJMKU0gAvVhfdV3ybrj7UaifoaZWgh79TcsGw2Uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LvEABsmSvqT808rY8JEO2r/ZHdUQFjF3Oe1YWGg+cy46eZpAevv7LeuRQb26HSsKQ
	 1c9C9iWvmmdQxgq6WTG+vMvSStAIckm4xmB1zJw2HYtCYY9EdqbXL2/Ag5TF1HBAhT
	 pQdhgDcRZXneifTpFc2WSQlaBl1Xr6sie2iD1vwELMKWXgdnzHNnADcx1XK7G/IoEF
	 2M3Epxm0LGqM6HMQwehzp0NX0DSloBIAoeeELVJDGOpmJcj5byWRnL0gp6DLns/B3i
	 36ap9p/1Me9HbBX5sz42ForeCbJPjQSyYo0tsCfVyL+EHBL2MI569DcuQnbETse+1l
	 GZxIN6PU0tKSQ==
Message-ID: <sashiko-outbox-271084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-its: Clear the ITS base address if
 registration fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raffaele Tranfaglia" <raffaele.tranfaglia@gmail.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261215-vgic-its-iodev-rollback-v1-1-ebc0e005e306@gmail.com>
References: <20261215-vgic-its-iodev-rollback-v1-0-ebc0e005e306@gmail.com>
 <20261215-vgic-its-iodev-rollback-v1-1-ebc0e005e306@gmail.com>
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
Date: Tue, 15 Dec 2026 16:38:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: vgic-its: TOCTOU race and shift UB on
  vgic_its_base rollback
--

commit 34e074ff13b396cce101fb5113cdc1db7aeaa34b
Author: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

KVM: arm64: vgic-its: Clear the ITS base address if registration fails

This commit resets its->vgic_its_base to VGIC_ADDR_UNDEF when
kvm_io_bus_register_dev() fails in vgic_register_its_iodev().

> diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-it=
s.c
> index 7e9b265b1f521..27f065946ad80 100644
> --- a/arch/arm64/kvm/vgic/vgic-its.c
> +++ b/arch/arm64/kvm/vgic/vgic-its.c
> @@ -1897,6 +1897,8 @@ static int vgic_register_its_iodev(struct kvm *kvm,=
 struct vgic_its *its,
>  	iodev->its =3D its;
>  	ret =3D kvm_io_bus_register_dev(kvm, KVM_MMIO_BUS, iodev->base_addr,
>  				      KVM_VGIC_V3_ITS_SIZE, &iodev->dev);
> +	if (ret)
> +		its->vgic_its_base =3D VGIC_ADDR_UNDEF;
>  out:
>  	mutex_unlock(&kvm->slots_lock);
> =20

[Severity: Medium]
Can rolling back its->vgic_its_base here race with
vgic_its_attr_regs_access() and trigger an out-of-bounds shift in
update_64bit_reg()?

vgic_register_its_iodev() publishes its->vgic_its_base before calling
kvm_io_bus_register_dev() while holding only kvm->slots_lock.  Meanwhile,
vgic_its_attr_regs_access() holds kvm->arch.config_lock without
kvm->slots_lock and reads its->vgic_its_base twice:

CPU0                              CPU1
vgic_register_its_iodev()         vgic_its_attr_regs_access()
  lock(&kvm->slots_lock)            lock(&kvm->arch.config_lock)
  its->vgic_its_base =3D addr
  kvm_io_bus_register_dev()         IS_VGIC_ADDR_UNDEF() -> false
    ...                             vgic_find_mmio_region()
    return -ENOSPC
  its->vgic_its_base =3D VGIC_ADDR_UNDEF
                                    addr =3D its->vgic_its_base + offset
                                    update_64bit_reg(..., addr & 7, 8, ...)
                                      <-- out-of-bounds shift

When its->vgic_its_base is reset to VGIC_ADDR_UNDEF (-1) before the offset
addition, addr wraps to offset - 1.  On an 8-byte write to a 64-bit register
like GITS_CBASER, addr & 7 is 7 and update_64bit_reg() evaluates
GENMASK_ULL(95, 32), causing an out-of-bounds shift and state corruption.

Even before the rollback, a concurrent caller can transiently read or modify
registers on an ITS whose registration is about to fail.

Setting iodev->base_addr =3D addr directly and assigning its->vgic_its_base
only after kvm_io_bus_register_dev() succeeds, under kvm->arch.config_lock
nested inside kvm->slots_lock, would avoid both the transient publication
and the rollback race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vgic-its-i=
odev-rollback-v1-0-ebc0e005e306@gmail.com?part=3D1
