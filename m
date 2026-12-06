Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566366;
	b=jsqnseRazhkIEVr2OjbRa3RNS/XghNpipH83HA1md3Yr0av3UrEBEH17tChUaQSdMtUZ
	 K0CWxELUvtuZnEIibb6fjTUgeqi3M9SE60bPeInB3KNgIHUHC1tax2b/HHfioyr/ZITJy
	 jHAl7Cva1EtEw1+p3poK/0o/m7/ABHbb2M6CwJYAHajWUtiy6kgsmb77jLMn15h83HP6k
	 rBIavA1MwfKhJO/6FZudjzDj1w9d7rLiCg6BBm1NykLtbTTTqM5BuHpLALnSy9rNTOQ2x
	 WEMA+TqrkBto/jXQWK9Z3R5APlhJ0qPJN+Mz1dTBXoiaHN04G4hsq+IqhHCGh/uIksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QqgcW57o94C3XlEdNmn7KyXMboDdjNUKQNhf4w4aibg=;
	b=s2wHBHzzRVbTfAfID7xgFhv64CFRQ7QFGaWGAIJ5LSKr2J6B4ezaRTQeIFg9XOjb3uy/
	 Fge5ID/QQS1qwGUKM0ibtzDlhvvbHABxBI6f+mHJrnuQLvrkeyi3H5JIM6x/DzEhRtL2Q
	 MQ2am6QhLTgAoMOONvJpYIP63EyzAcPbqrMkX/GqW0EE7zV70TY6DZv/f9Sz0JeTdQmaq
	 g8lYp3rXCIcIqY9JHaMpr0U6MOiABXIrNgwI0ltQ8CqFN+1kUaB/T8AOfDP0+/UImvHZE
	 9OOmI+2ncvljkD3iKtXPS9heIdYRBNS5LFBD8iRlCvjLlHBHyqAw4CqFcnhxHUI3QEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJfuvwIZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE325606A31F;
	Sun,  6 Dec 2026 14:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJfuvwIZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1947E1F0092B;
	Sun,  6 Dec 2026 14:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566366;
	bh=QqgcW57o94C3XlEdNmn7KyXMboDdjNUKQNhf4w4aibg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lJfuvwIZH2inxPOPEWfx4xXLrIaQqkhDG+yD2JkKsY23YPAppIjwHCz2ZqKCPKotT
	 HxVkwfXFrA4G+J4e2zVtYoT2681AUs7SVL9OoEBxnkGpVapdGv+Xw0TCufug4GjMBW
	 qpy57msZ7DQLex78uD/76W8ui5RW0mZWHbdLlhd5h2IUWhzUtdoqLo5gc4Cg1iuO0Y
	 ALv/7j2c2z5yr0tpeWnwagqVo6rsgYq7UuY0nodD9/0Q1V4+NuQCTuV+iwLFLABiV9
	 0rHvgLkj3FfmR/GA4LSHmBXybfy6UNMkY5tdotOhrYkkEBNaBRhFCDzDJLF3upSlg7
	 2byVND9jQYV9w==
Message-ID: <sashiko-outbox-252472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/10] KVM: arm64: vgic: Pass the enable state of HW
 SGIs to the ITS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206135354.1519499-7-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
 <20261206135354.1519499-7-justin.he@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:12:45 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: vgic: direct sgi_config write in
  vgic_set_hw_sgi_enable()
- [Low] KVM: arm64: vgic: missing Fixes trailers for direct vSGI enable
  bug fix
--

commit 0093b1a5ce80755e4cf613771d63bd0d2ac5e0e5
Author: Jia He <justin.he@arm.com>

> KVM: arm64: vgic: Pass the enable state of HW SGIs to the ITS
>
> With direct vSGIs, the ITS holds each SGI's enable state in the vPE's
> sgi_config. Guest writes to GICR_ISENABLER0/ICENABLER0 currently use
> enable_irq()/disable_irq_nosync() on the host IRQ, while userspace
> accessors do not update the ITS at all.
>
> Because vgic_v4_enable_vsgis() only activates the host IRQs, their
> descriptors remain disabled and masked. disable_irq_nosync() therefore
> only bumps the disable depth and never reaches the ITS, leaving the SGI
> enabled in hardware.
>
> Update sgi_config and send a VSGI command for both guest and userspace
> enable/disable writes, matching group and priority updates. On failure,
> the hardware enable state is unknown, so mark the VM dead and return
> -EIO to userspace (a guest vCPU exits on KVM_REQ_VM_DEAD). Group and
> priority updates continue to only warn.
>
> Signed-off-by: Jia He <justin.he@arm.com>

[Severity: Low]
This fixes direct vSGI enable/disable handling for both guest and
userspace writes.  Should this include:

  Fixes: ef1820be4777 ("KVM: arm64: GICv4.1: Add direct injection capabilit=
y to SGI registers")
  Fixes: 41ee52ecbcdc ("KVM: arm: vgic: Only use the virtual state when use=
rspace accesses enable bits")

> diff --git a/arch/arm64/kvm/vgic/vgic-mmio.c b/arch/arm64/kvm/vgic/vgic-m=
mio.c
> index fddb9da0403d5..af84f18d057be 100644
> --- a/arch/arm64/kvm/vgic/vgic-mmio.c
> +++ b/arch/arm64/kvm/vgic/vgic-mmio.c
> @@ -66,6 +66,22 @@ static void vgic_update_vsgi(struct vgic_irq *irq)
>  	WARN_ON(its_prop_update_vsgi(irq->host_irq, irq->priority, irq->group));
>  }
> =20
> +/*
> + * Must be called with the irq_lock held. On failure, the caller must ma=
rk
> + * the VM dead once it has dropped the lock.
> + */
> +static int vgic_set_hw_sgi_enable(struct vgic_irq *irq, bool enable)
> +{
> +	struct its_vpe *vpe =3D &irq->target_vcpu->arch.vgic_cpu.vgic_v3.its_vp=
e;
> +
> +	if (irq->enabled =3D=3D enable)
> +		return 0;
> +
> +	irq->enabled =3D enable;
> +	vpe->sgi_config[irq->intid].enabled =3D enable;
> +	return its_prop_update_vsgi(irq->host_irq, irq->priority, irq->group);
> +}

[Severity: Low]
Should the enable state be passed through its_prop_update_vsgi() instead
of writing vpe->sgi_config[] directly from vgic-mmio.c?

Updating sgi_config[].enabled here runs outside irq_desc->lock and relies
on its_sgi_set_vcpu_affinity() calling its_configure_sgi() even when
priority and group are unchanged.  Since vgic-mmio.c is its sole caller,
passing enable via PROP_UPDATE_VSGI keeps sgi_config inside the ITS.

Also, once enable_irq() and disable_irq_nosync() are removed here,
its_sgi_mask_irq(), its_sgi_unmask_irq(), and IRQ_DISABLE_UNLAZY in
drivers/irqchip/irq-gic-v3-its.c have no remaining callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135354.1519=
499-1-justin.he@arm.com?part=3D6
