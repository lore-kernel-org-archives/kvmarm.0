Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549671;
	b=sbm3x4pGOzqwg6TqT8p08O3GOrikV2Wf3MYtgYGWu/yh/ODY6zoj5duBtKziAODLixuf
	 3FXyCDv/+DL97CUXUTkD5H9y2vVWn3R9AdImELvZfDz+uc5o2AFxHhY9WACMEKT6X7I6Z
	 B1E/9SZsZi2v2esUPucrCHFZX3VogxmoUaiBZlc4lmYldTPZjVpWHr25gnuCdyevYsSCZ
	 DOGeSSt8MOuZyQHC9NvSPV3fgfGIGSB6KgTbJHgOd3bJCl/VuAvWcC1G2g23KaLL8rwoJ
	 h8WzvC1o0W26pX7CHHGnQwcgyh3nxBzUVtukOwxzCcQ4pDsaT+oRByCZLgj/DXdhbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BJNLYuIZJGGMWxXFvvb/5eETPOpycz2JfcWagO6L8pk=;
	b=zlGfSyXtktJYSpC68zmNNpGSWKXI5zAf9RkwKdaW1DrBXKcgLvL9B4t6j2gJLzGV4jph
	 5kboUxqH3Kn4vHuMo2E+0mpDGFhxDKzmFgEsN4uWosHwYaHbv/xEywA1J+3kLHWT/cYfD
	 pM0au5VglQh0ptQHFvx+1WdWIn3zUulv9I7eOUt6e1hdRvTOYV6wj+yjsWxQROdJMCfYr
	 awPoi+wBpd0QhieORhmLEIBHfbRfbw8TDyisWPbbrZv8+ojBaKlgiXlCO7YJcWGbS8ubw
	 geK5O4oKcFl15u6NyixvXMLVeaNym9wyo3/I9KOrBlc96obtMA7GYYen+2V8vIl18sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcBVNJF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B38B606A31F
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 13:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcBVNJF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5270B1F000DA;
	Tue, 29 Dec 2026 13:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549671;
	bh=BJNLYuIZJGGMWxXFvvb/5eETPOpycz2JfcWagO6L8pk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jcBVNJF68m3r6JtLegY34i56wvrF95JuLX1r39LDPYlERS6CQvrnI/0KY8JULuL0j
	 EA2bQUJGa6cM7vUwxOurHJDuCPDjcMxU8uQfH2diIgDajdOple7epd08meyS7XUFax
	 T1HZYx4KHI8+nBpwrQld0nfPHWK6vMB/YBxIvBz8pKAJ60z19fxF50ChxHANAzzduB
	 Dnhf35aykA6ER9pGQ3ro8JGOwp3LS067+A7582O0hW6BsbnkVGF4kQPP3K/pzccTa1
	 q3V9esNi9A6kXTTKwmaQosqp+2dAfWZOJajDhS7aVbvORrfa26jzFlP6/jiSUuLD7e
	 iD8veUhCvpVZw==
Message-ID: <sashiko-outbox-291569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Notify irqfds on EOI even if
 not seen active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mostafa Saleh" <smostafa@google.com>, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261229125417.3639792-2-smostafa@google.com>
References: <20261229125417.3639792-1-smostafa@google.com>
 <20261229125417.3639792-2-smostafa@google.com>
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
Date: Tue, 29 Dec 2026 13:07:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: vgic_v3_deactivate() lock-drop race duplicates
  EOI notifications
--

commit 9771e2a62c57d4b0e0ba4ae623fd9a0898766f93
Author: Mostafa Saleh <smostafa@google.com>

KVM: arm64: vgic-v3: Notify irqfds on EOI even if not seen active

This commit adds a from_lr parameter to vgic_v3_fold_lr() and treats an
interrupt as deactivated when an actual LR signals an EOI maintenance
interrupt, even if irq->active was not previously observed as set.

> diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
> index 65b77fb35be37..38cd21171bcbc 100644
> --- a/arch/arm64/kvm/vgic/vgic-v3.c
> +++ b/arch/arm64/kvm/vgic/vgic-v3.c

[ ... ]

> @@ -93,7 +93,13 @@ static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64=
 val)
>  		/* Always preserve the active bit for !LPIs, note deactivation */
>  		if (irq->intid >=3D VGIC_MIN_LPI)
>  			val &=3D ~ICH_LR_ACTIVE_BIT;
> -		deactivated =3D irq->active && !(val & ICH_LR_ACTIVE_BIT);
> +
> +		/*
> +		 * The guest can ack and deactivate an IRQ between two folds, so
> +		 * one that was in an LR may never have been seen active.
> +		 */
> +		deactivated =3D (irq->active && !(val & ICH_LR_ACTIVE_BIT)) ||
> +			      (from_lr && lr_signals_eoi_mi(val));
>  		irq->active =3D !!(val & ICH_LR_ACTIVE_BIT);

[Severity: Medium]
Can this race with vgic_v3_deactivate() to fire kvm_notify_acked_irq() and
decrement active_spis twice for the same level-triggered SPI?

vgic_v3_deactivate() drops irq->irq_lock after checking !irq->on_lr and
before calling vgic_v3_fold_lr(vcpu, lr, false).  During that window,
target_vcpu can populate the SPI into a hardware LR:

CPU0 (target_vcpu)                CPU1
                                  vgic_v3_deactivate()
                                    lock(&irq->irq_lock)
                                    check !irq->on_lr
                                    lr =3D vgic_v3_compute_lr() & ~ACTIVE
                                    unlock(&irq->irq_lock)
vgic_v3_populate_lr()
  lock(&irq->irq_lock)
  load LR (ACTIVE | EOI)
  irq->on_lr =3D true
  unlock(&irq->irq_lock)
                                    vgic_v3_fold_lr(vcpu, lr, false)
                                      lock(&irq->irq_lock)
                                      deactivated =3D true; irq->active =3D=
 false
                                      irq->on_lr =3D false
                                      unlock(&irq->irq_lock)
                                      kvm_notify_acked_irq()
                                      atomic_dec_if_positive(&active_spis)
guest deactivates LR
vgic_v3_fold_lr(vcpu, val, true)
  deactivated =3D true              <-- from_lr && lr_signals_eoi_mi(val)
  kvm_notify_acked_irq()          <-- duplicate notification
  atomic_dec_if_positive(...)     <-- duplicate decrement

The duplicate kvm_notify_acked_irq() can race with an incoming re-assert and
drop a VFIO interrupt, and the extra decrement can bring active_spis to zero
early and turn off ICH_HCR_EL2_TDIR trapping while another SPI is still
active.  vgic_v3_fold_lr() also clears irq->on_lr unconditionally when
from_lr is false, clobbering target_vcpu's live LR tracking.

Re-checking irq->on_lr inside vgic_v3_fold_lr() (or holding irq->irq_lock
across the fold) and only clearing irq->on_lr when from_lr is true would
close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229125417.3639=
792-1-smostafa@google.com?part=3D1
