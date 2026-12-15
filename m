Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352698;
	b=mAopXp9spgXYAhrtjGYSa9jICb8snDOI4w2raOte5iqGghBlXX6VAlmlwAtjNq800dNq
	 yH8vUb+i2OctW0YVRhGSHk1cR/uFbQRPKkMIrpgAVAA+wmndYTzxBwQG4wJy2I0xvg9Di
	 CgfqXAbR//F+vlSXjieyAMJAzV8FuapJ2uUr7678W7kRxWkrFyvj+/Z1eb7IVlunPfz0l
	 GLocaa5Jjoh1FFWrw9e3qQyshmM0QKbwpCfGofVf8jiWKk5KlGovtJRxswvrICXDhSgxI
	 CMsgOGNlVx1ZAgh+3Von75TREn34ldzhTGv9NXqKiJ9cqyVLCcbdmYpe4vy6c+WCsJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2PKtg/ObANoMF7tDzN1OzyvzgMQdfMn5g0JCN8LrCac=;
	b=ADz1kU6AbbY6rFz8Mk78/HtUoq9SWFOakbVOJUapsHZZU+4nxcUY9+Y5PxM4oBzb93Fo
	 I2/o6InNQpmdS5+ABoJw3Js4idiz2Gx08C7kqIDhcPxmgqDblzNt0VYKO6Pv6wflsY3Jd
	 WAJ4KqUwVO/FzOBH00zAyIjjBf10UZ3mukkEoF9TEH8DMdHum+/TrbZ+wcjO1wxgyK7oG
	 nYKtL2Z6ptemXYBeFeqoV+3m06ef5IKTeG89OOvDZxnNO/n+XGgUJP5PpAGJKONWI3rzV
	 K9lJ5Kls1nK+mbXvWayfOX+66BflnOZrUU3NzjBR1GXtDCG4KdOgVLTosjzNrS5SB/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhOGvT5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB0D606A31D;
	Tue, 15 Dec 2026 16:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhOGvT5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAFF81F01564;
	Tue, 15 Dec 2026 16:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352697;
	bh=2PKtg/ObANoMF7tDzN1OzyvzgMQdfMn5g0JCN8LrCac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FhOGvT5XWBD425btVvAnO7FLI+uUa9J68SlCEyG/9uCx8Ru4w29h+pl20H0oEl2CX
	 SHSQWAvtfUVClMKyQ7R75ennsDkfq0yIWMB70CK6jkb15mn/CFWXQTon9uf2TKvaVg
	 kjRq19as5cfzIOdS8CDnOFu/nEyw9JC4apH73mgCVDatBaMGccPrjRDwldJ6G9t40a
	 nLNUS83BoEOj3vsTj+rgOAxpBngwaPNMraUuL9Yoer+yP+YyWPlHx8Nw6NFgkm8AYk
	 1KQ4rXLHhtYAvwtReJtFGtYovbh1WEH4O07OXs/qnb+SZLerRV7leRkfGE0l/GukxK
	 4f+a5EIqWpujg==
Message-ID: <sashiko-outbox-271085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Test ITS base address retry
 after a full MMIO bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raffaele Tranfaglia" <raffaele.tranfaglia@gmail.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261215-vgic-its-iodev-rollback-v1-2-ebc0e005e306@gmail.com>
References: <20261215-vgic-its-iodev-rollback-v1-0-ebc0e005e306@gmail.com>
 <20261215-vgic-its-iodev-rollback-v1-2-ebc0e005e306@gmail.com>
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
Date: Tue, 15 Dec 2026 16:38:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: vgic-its: data race on vgic_its_base in
  vgic_register_its_iodev()
--

commit 88d4d77702ec00186c148d96cb28ebf198d05a40
Author: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

KVM: arm64: selftests: Test ITS base address retry after a full MMIO bus

This commit adds a selftest in vgic_init.c that fills the MMIO bus with
coalesced MMIO zones, verifies that setting the ITS base address fails with
-ENOSPC without retaining the failed address, and checks that retrying
succeeds after freeing a zone.

> diff --git a/tools/testing/selftests/kvm/arm64/vgic_init.c b/tools/testin=
g/selftests/kvm/arm64/vgic_init.c
> index 5a30f3cb039be..9db51d6c870a3 100644
> --- a/tools/testing/selftests/kvm/arm64/vgic_init.c
> +++ b/tools/testing/selftests/kvm/arm64/vgic_init.c
> @@ -774,6 +774,73 @@ static void test_v3_its_region(void)
[ ... ]
> +static void test_v3_its_region_retry(void)
> +{
[ ... ]
> +	addr =3D ITS_RETRY_BASE;
> +	ret =3D __kvm_device_attr_set(its_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
> +				    KVM_VGIC_ITS_ADDR_TYPE, &addr);
> +	TEST_ASSERT(ret && errno =3D=3D ENOSPC,
> +		    "register ITS region on a full MMIO bus");
> +
> +	kvm_device_attr_get(its_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
> +			    KVM_VGIC_ITS_ADDR_TYPE, &addr);
> +	TEST_ASSERT(addr !=3D ITS_RETRY_BASE,
> +		    "ITS base kept after a failed registration");

[Severity: Medium]
In commit "KVM: arm64: vgic-its: Clear the ITS base address if registration
fails", can clearing its->vgic_its_base on failure in
vgic_register_its_iodev() race with concurrent ITS attribute accesses?

vgic_register_its_iodev() publishes its->vgic_its_base =3D addr before call=
ing
kvm_io_bus_register_dev() and rolls it back to VGIC_ADDR_UNDEF (-1) on
failure while holding only kvm->slots_lock.  vgic_its_attr_regs_access()
holds kvm->arch.config_lock without kvm->slots_lock and reads
its->vgic_its_base twice across vgic_find_mmio_region():

CPU0                              CPU1
vgic_register_its_iodev()
  mutex_lock(&kvm->slots_lock)
  its->vgic_its_base =3D addr
  kvm_io_bus_register_dev()
                                  vgic_its_attr_regs_access()
                                    mutex_lock(&kvm->arch.config_lock)
                                    IS_VGIC_ADDR_UNDEF(its->vgic_its_base)
                                      /* sees addr, continues */
                                    vgic_find_mmio_region()
    /* fails with -ENOSPC */
  its->vgic_its_base =3D VGIC_ADDR_UNDEF
  mutex_unlock(&kvm->slots_lock)
                                    addr =3D its->vgic_its_base + offset
                                      /* computes offset - 1 */
                                    ...
                                      update_64bit_reg()  <-- negative shift

For a 64-bit register write such as GITS_CBASER or GITS_BASER + 8, passing
(addr & 7) =3D=3D 7 and len =3D=3D 8 to update_64bit_reg() evaluates
GENMASK_ULL(95, 32), triggering a shift-out-of-bounds (-32) and corrupting
ITS register state (such as writing GITS_BASER1 into
its->baser_device_table).

While kvm_io_bus_register_dev() is in flight, unlocked vgic_its_get_attr()
can also transiently return the failed address, and a concurrent
vgic_its_set_attr() can spuriously fail with -EEXIST in
vgic_check_iorange().

Setting iodev->base_addr =3D addr directly, publishing
its->vgic_its_base =3D addr only after kvm_io_bus_register_dev() succeeds,
and synchronizing its->vgic_its_base accesses under kvm->arch.config_lock
would avoid exposing the transient address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vgic-its-i=
odev-rollback-v1-0-ebc0e005e306@gmail.com?part=3D2
