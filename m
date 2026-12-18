Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593498;
	b=Txan/6mUnXHooCDVFXFC61usKvSDl5tM/vgcY1mtoUuPE/lSdsVDGl/9/EctPdkDFc/u
	 CmgL+WvOYdUmXu1UcThs9A8p9aWZGGzRNXwh1Gq9rsAxfpg/gOfBAJcSrutWn7pKWBrF9
	 iLoJANMTmADupnkDbqlir4T3UfKheyx/rCo3rHYHr2fuBTk5qxBQfTJCWKxNzlZW87oOr
	 L48rXHvUdZRNhKIs5WKTMzJUdkRVGlLpVLwTTWgKlRidfz7alvkVvoUtKfb9MgM5N1C1/
	 moQsV+t9N7gbAttaJOR8Z2sDuQekXjhyU4wKJzwWGOQuKIyxqjO3pSevICjY4c+DGQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MwkGiE6gb4/0gyX9Y60iN1pAGfCCFK9w75sHZvtWlf4=;
	b=vyQWGkGbZgWn6J+M2WEPZHuHffGbyoKHL5um7bQvKvurBSyLYXvNxQNg14SMUnMjkpJi
	 Jy1VTmwAJBVG3lzwemgb9WiaEgB6K7ynbQLC8l3pbZpYaXfl7QMGwnxxw2lIhd3Tw4YgE
	 tBWuYd79/I7x4cBSndh6Msv3XIcICfOrMBWu0qGgQ/froxPal46+rehsXA3wLHz4Xm9eJ
	 /6a4xOWRSv0i4r9vUb1Vz/s96j2UbKtM1pf+dIlrbh9vy2tFmsoXNbHqjjcWPLuY62vwD
	 cmtamnKOg3v9nGWTyeEj2kGca5uILJHk7eOLWdoETUwoJUeYjKq6m6VYUhbP5s+eGSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqdxHHG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC90606A337;
	Fri, 18 Dec 2026 11:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqdxHHG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04D4D1F000DA;
	Fri, 18 Dec 2026 11:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593498;
	bh=MwkGiE6gb4/0gyX9Y60iN1pAGfCCFK9w75sHZvtWlf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gqdxHHG0eEmoWaUw0SV6BG+KEGdZbYnQTB0CrsbFGA+Sn5OtA1vK8E+5UAvlVowyU
	 qAZ8E9nYyfiz7x2cRmMzd5bESdHdZC+Oid9rdDFDHMS4OSnxaWKsJP61cMnfKiffdQ
	 T0uIULu8hEq+fzum515SBrJcZhAOcuLseapicpy77OBMVCL648Vpf10e1eiwQOWIUN
	 qmWueTz32cuZpUG7D32KJOp4B9Xz/o/dNsn/XPPyYI2BDf6RscFetXHlqvwzvpNtYV
	 y6Du5w6/ZcB8p0ymVGd9Ht0tCKd+UKnkHca9FqpFDQ2M7B33uQDU75DUYG8Y6wQPMe
	 T9+JQ4cP9VfZg==
Message-ID: <sashiko-outbox-277446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] KVM: arm64: vgic-its: Reset ->vgic_its_base on
 error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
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
Date: Fri, 18 Dec 2026 11:31:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: vgic-its: premature vgic_its_base set/reset races
  with readers
--

commit 484ed772c7585ee5b79efb9c1aa92f669027b145
Author: Dan Carpenter <dan@pereq.eu>

KVM: arm64: vgic-its: Reset ->vgic_its_base on error path

This patch resets its->vgic_its_base back to VGIC_ADDR_UNDEF when
kvm_io_bus_register_dev() fails in vgic_register_its_iodev().

> diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-it=
s.c
> index fb6be8d74f219..68727c091db5b 100644
> --- a/arch/arm64/kvm/vgic/vgic-its.c
> +++ b/arch/arm64/kvm/vgic/vgic-its.c
> @@ -1905,6 +1905,8 @@ static int vgic_register_its_iodev(struct kvm *kvm,=
 struct vgic_its *its,
>  	iodev->its =3D its;
>  	ret =3D kvm_io_bus_register_dev(kvm, KVM_MMIO_BUS, iodev->base_addr,
>  				      KVM_VGIC_V3_ITS_SIZE, &iodev->dev);
> +	if (ret)
> +		its->vgic_its_base =3D VGIC_ADDR_UNDEF;
>  out:
>  	mutex_unlock(&kvm->slots_lock);

[Severity: Medium]
Can setting its->vgic_its_base before kvm_io_bus_register_dev() and resetti=
ng
it to VGIC_ADDR_UNDEF on failure race with concurrent readers?

vgic_register_its_iodev() holds kvm->slots_lock, while
vgic_its_attr_regs_access() holds kvm->arch.config_lock and reads
its->vgic_its_base twice.  After filling NR_IOBUS_DEVS slots, userspace can
trigger -ENOSPC in a loop alongside KVM_DEV_ARM_VGIC_GRP_ITS_REGS:

CPU0                            CPU1
vgic_register_its_iodev()
  its->vgic_its_base =3D addr
  kvm_io_bus_register_dev()
                                vgic_its_attr_regs_access()
                                  IS_VGIC_ADDR_UNDEF(its->vgic_its_base)
                                  vgic_find_mmio_region(...)
  // fails with -ENOSPC
  its->vgic_its_base =3D
      VGIC_ADDR_UNDEF
                                  addr =3D its->vgic_its_base + offset
                                  ...
                                    update_64bit_reg(..., 7, 8, ...)
                                      <-- GENMASK_ULL(95, 32) shift UB

When its->vgic_its_base reloads as VGIC_ADDR_UNDEF (-1), addr wraps to
offset - 1.  For 64-bit registers like GITS_BASER1, addr & 7 is 7 with
len =3D 8, so update_64bit_reg() evaluates GENMASK_ULL(95, 32) (a shift by =
-32,
hitting UBSAN shift-out-of-bounds) and BASER_INDEX() selects GITS_BASER0.

Concurrent vgic_its_get_attr() calls also read its->vgic_its_base unlocked =
and
can observe the transient base address of a failing registration.

Assigning iodev->base_addr =3D addr directly and only publishing
its->vgic_its_base =3D addr after kvm_io_bus_register_dev() succeeds would =
avoid
both the premature visibility and the rollback race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vgic-setup=
-v1-0-b4fac7ab895f@pereq.eu?part=3D1
