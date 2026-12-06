Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566515;
	b=rucGAE+yFcxWCeRYEdHgL1sY2GOoidaUyEX7HhBZ2URcXD7lCfG6JTUhU3iGvCpiqNM/
	 f64ylWFA5zlkSj6gHVuzf8wH46oyYWNwE+ri4IT+31L/XakkOc+LsPQyDSwcAnMAow7XR
	 u9voEmShanmc5e3XJWaTQ/z8gz1/sWy/yPFZv1p0dn7izquRi2tI3HmZgPLkVleUTuV3J
	 PQQoDDlrUsQUgKGnCcfzEsYK9M4RTntLu/WM4U6XyoWB5KzJYIjT5rcFacGHH6+4oZ8CS
	 dw0nVD72sZ8l+pCcjbyl0rYfvTSZFdFCsOmaLwSavkhDvFnIjjK/nzJ13BxOhVkW1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=W0EpBQS1cOqKFWwYUrGAFlXoqRyFKEnkc/W1llUmIJY=;
	b=dKTMsI86AewDP6DxboYWIvbb59NU2wEyS8LkDClVjcCIzq0AO1aLa/mZYJOqYIJJZd42
	 S1aayc8gSTmIx3U+ln+jpps3SHGDVDrehtSA7uK7WuYH5SiDGbE4SEncQAeuu6J6ad+qG
	 GzOHTCIeNtnm0KH2uAfD6KOo9Vy+MZ1ozrpfNb3yBBD7Tb08nvT2JAPkryzVwwQ6WKsjG
	 1/IgHFDt8RZvIVrOtHc07YZVBB7pQKngbGc6e8lBML1K1o1prFa6/vsNVkGNSAEis2Thd
	 nSfxAdu7Czb3UOggDeaOSj36QpUHQtes6JKc9I4lBCHLvO9SN59x6TB3wEnGwbzzMMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO2E+QSX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB648606A321;
	Sun,  6 Dec 2026 14:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO2E+QSX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4DC1F0093B;
	Sun,  6 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566515;
	bh=W0EpBQS1cOqKFWwYUrGAFlXoqRyFKEnkc/W1llUmIJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dO2E+QSX+q04obDYfPJLuvjQT/HSXcVvn6n4abVGSbhukI8ukYzOl2OXDSRimFXtW
	 sgqgnxQzk+/M14eT6W2iSPaxzf3aIeaqe3H4Ydt4PmRPZv2RdOGZjaIcleggTS2x0e
	 WeY6X2rst7YNhtlnCoSi0LFglM/NP+FTcMj//u4D2iyWSifvcHARzVVZJbRJ9XSWTp
	 YyuxTONJOvNIEy+fj9P+Xl6MG3MmmYvx4FbnL5li+OkXQArXA8r5bWcMrMg5bVMS6b
	 8Xi9kdQ25LWq3RKD3wtz+mZrHWe1tkgCIA3RZxv/7oJcx3qwm9J+kGa83h+6Kqn4gX
	 5/lGMAGnKzxvg==
Message-ID: <sashiko-outbox-252475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/10] KVM: arm64: Check clearing the pending state of
 vSGIs moved to SW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206135354.1519499-5-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
 <20261206135354.1519499-5-justin.he@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:15:15 +0000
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
- [Low] KVM: arm64: missing Fixes trailer for vgic_v4_disable_vsgis()
  fix
- [Low] KVM: arm64: GICv4.1 GITS_SGIR ordering before GICR_VSGIPENDR
  check
--

commit 073c65a6937b0fe203bf865d80e90fbe583e51f5
Author: Jia He <justin.he@arm.com>

> KVM: arm64: Check clearing the pending state of vSGIs moved to SW
>
> vgic_v4_disable_vsgis() copies each vSGI's pending state into
> pending_latch and then calls irq_domain_deactivate_irq(). Deactivation
> sends two VSGI commands (disable and clear pending) and cannot return
> an error. If both fail, the SGI stays enabled and pending in the ITS
> while also pending in SW, so the guest takes it twice once the vPE
> becomes resident again.
>
> Clear the pending state of a pending SGI with irq_set_irqchip_state()
> before deactivating it. On failure, leave the SGI in HW and return the
> error so the VM is marked dead. All vCPUs are halted during the switch,
> so the SGI cannot become pending again in between.
>
> Signed-off-by: Jia He <justin.he@arm.com>

[Severity: Low]
This looks like a bug fix for vgic_v4_disable_vsgis().  Should this
include:

  Fixes: bacf2c60548b ("KVM: arm64: GICv4.1: Allow SGIs to switch between H=
W and SW interrupts")

> diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
> index fd0e7b2521c85..b2fd23366aff9 100644
> --- a/arch/arm64/kvm/vgic/vgic-v4.c
> +++ b/arch/arm64/kvm/vgic/vgic-v4.c
> @@ -180,6 +180,17 @@ static int vgic_v4_disable_vsgis(struct kvm_vcpu *vc=
pu)
>  		if (ret)
>  			goto unlock;
> =20
> +		/*
> +		 * Deactivation can't report a failure to clear the pending
> +		 * state, so clear it first.
> +		 */
> +		if (pending) {
> +			ret =3D irq_set_irqchip_state(irq->host_irq,
> +						    IRQCHIP_STATE_PENDING, false);
> +			if (ret)
> +				goto unlock;
> +		}
> +
>  		irq->hw =3D false;
>  		irq->pending_latch =3D pending;

[Severity: Low]
This rests on a GICv4.1 architecture detail not confirmed from the
kernel source: can a prior writeq_relaxed() to GITS_SGIR (without a
VSYNC) still be in flight to the redistributor so that
its_sgi_get_irqchip_state() sees pending =3D=3D false before it arrives?

kvm_arm_halt_guest() uses KVM_REQ_SLEEP, which only waits for vCPUs
with mode !=3D OUTSIDE_GUEST_MODE, so a vCPU already in a host exit
handler like vgic_v3_queue_sgi() can write GITS_SGIR and release
irq->irq_lock right before vgic_v4_disable_vsgis() acquires it:

vCPU0 (vgic_v4_disable_vsgis)      vCPU1 (OUTSIDE_GUEST_MODE)
                                   vgic_v3_queue_sgi()
                                     lock(&irq->irq_lock)
                                     its_sgi_set_irqchip_state(..., true)
                                       writeq_relaxed(..., GITS_SGIR)
                                     unlock(&irq->irq_lock)
lock(&irq->irq_lock)
irq_get_irqchip_state() -> false   <-- GITS_SGIR still in flight?
irq->hw =3D false
irq->pending_latch =3D false
irq_domain_deactivate_irq()
unlock(&irq->irq_lock)

If GICR_VSGIPENDR can read false while GITS_SGIR is still in flight,
vgic_v4_disable_vsgis() skips irq_set_irqchip_state(..., false) and
relies on irq_domain_deactivate_irq().  The SGI would then be lost if
deactivation succeeds, or left pending in hardware if it fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135354.1519=
499-1-justin.he@arm.com?part=3D4
