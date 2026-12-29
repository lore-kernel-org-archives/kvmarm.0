Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553509;
	b=L59dsof5CML7McjH43V8ZYC1NZ2HWkInWM0GBlPNHpakiPTV5l9EmDkZY5tPvaXuO2bY
	 FXSbvXBgUL93KGnIcAv8fbJOHlb8oS/6enSP9zMaqyJldS9O+3/b+THYiJDzYzDAlrK52
	 G0eGPAIMNX6aDHKMrE592LmmDFTXRepLoPx06c7k2p77D+uQXHRQb11qNk6C2u8zNDHdZ
	 0S/8eBiMvM5REsltpsOu6/3EdsFI9tZrHn5wu+IwrCP65n9Avy8tgWq5hZXTuAiM0GvDH
	 vs6eHBgKDBUTxO8P35zCHvHpIcRkc+Zw6c/PBxGeaEoVcZ96gsGPAtqC2EUmUzmiUCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=3iZGADdnDJzxWEVbrGon9AzLeyO5R8/i4slDpafRnSc=;
	b=xu1/0e0fcyl/Jq342Q7XCpwGMwavAIjzmaWpOmZE036l1QHI34o/ryH7U8FkKMj1KV9d
	 wHP8kGmBcP13h+utqio0r8OwkmL+ecPboehgIdxM1MmotrYdwLQkkrZU/EKop6LRvcptC
	 TP9MvZ1LAfUDdm88lqS258LYIS9UKCAd7lHBHl5KRoTTRAw2+FvzglvhIlnaOzAfrt77a
	 LCEvaLRAis47hjUVfL4fD23gAAGf6liIyzrJRnstSx5cl78m/zKG5MIMc2ds+TzBxcatL
	 2twk4E7PIeIdGhN0q/2F3OCKdchAH3BP5PvwFmxMSVCl4C+1xSZQHbNSn2DkQGc7OUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B0rYgcRA;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC22D606A335
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 14:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC22D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B0rYgcRA
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a018493d57so372405e9.0
        for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 06:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798553507; x=1799158307; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iZGADdnDJzxWEVbrGon9AzLeyO5R8/i4slDpafRnSc=;
        b=B0rYgcRAYwTNg28OsQMsTHOApW3zfiRr5NMq6RAKD8kCkl4tbC4B0p2y/f+PzGoE2m
         BSfxzYM+ow7L3Y7n0S2HP/+oivrAzW+inxnBtzv8ggIDnucudiwouJaUGrj2OJHjsFBy
         61VDEKOC8jZaADTY+KL+JwP+Nbq+jaNLhWps35TW/38SVWWV/Stwv/xUNYjd0WGv3Mob
         cfKnao5i7vmfBDTXut0MBP2DTnejLM0Xyv4oq5vZLMWwojQ026evGL35Cd4TLHGAQcq1
         g3XEiWCDbS6r87u7d/GR26Iwsb5L4XDjzJak7hUetUWbtNQYDm+20+aamAIlZR9Tt/tv
         GJRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553507; x=1799158307;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3iZGADdnDJzxWEVbrGon9AzLeyO5R8/i4slDpafRnSc=;
        b=N9gZ5xn+0kRQhvJTWYezgKad9oyddV62Bv91CWKFFMEhfMI5Etenux8FztenBSZxTP
         c+JQBzi267+9AiPAYnIuodqk5EYWEXsJkdOrIYLu0sQzJwx+FymFL4bUDOWkPbqPMWFL
         /sYHs0/g3/s5ai9GcgsTCjPUZTDA97rcS166EjcE8s3V1Z0D2wv3kFaLbLZbvC/GTtpR
         JdYyd45lfvIPQVr69k+/Xtib3TAn+x2SJRt6sNJNXULzniYAEZlkJCbIzPzS3SoQ9b5I
         2TUv9ijpiPjFGLCw/KTUenrhcbSwogUuWX8L+T9OERqAsqGVhKEpQ82MUvA4ZYi4FIgJ
         +xJA==
X-Gm-Message-State: AB4q+uHmWeS8LdQ5Mr5EL/WT6fxB+PuKzwvdlE8bsLM2pcgRoetGLsm6
	66aGnb2JdlG18T+pDnGBxDxPFPFYibwS+rKtPkpF1d22YTS07qkm12FFPCbvuTD0JcwYkqpyKI/
	zh7tDvA==
X-Gm-Gg: AZFdTZfH4e77ZCpM4dY4b7usBMr5UzsodCpq7bULDFwdjpbDe4Dz8YAM60R+Zy9HErt
	i6Z1sfJ5CpbJ7WGSIb8RiHJBubSCJ+JGfIb0tYy6/U7t57RfZ0HydKrW/kSAmkRG6lDTs2sAgdw
	Sqp12KqOh1opbmy6tDy04+Aqau964pjO+MFKSE/OUuqhgnM0hWIsWOFFeOycZNp/U+zZO+2jkSB
	hdwDQuIy003r98Xm/iA4pMtbkRQu2mSojI6Pp2WmKJFoxjAiXZmeh8PGAJPxbNGyA0ycEn5/5ti
	MHMM+X1oEWizgMhrXUHAAVyvr8nnfnnC2fl3z/gHirCrUg6ER0//K9iMuLU8ZTFuRvHa2dNXwIF
	C9NTk/WwbQ6sJ6ne7HvATdqQnbdENcFmrIOIok7DSokIXaNybuGbyRce5uIIRwQWvcTV9ByNOQd
	GkAFAQEQV5T+CSA5B5n7McxkNvqtNMep0NyCzoAX9LvObxsBww32tKE/K+iXL1gu35GeqogTBbp
	P/0DOcGwEr7VX3jxu0/LikNO867tQDDZVYxgkHxec4QfWJuIAqb4QtYGfawVA3VYawWzuyehjSZ
	oed8m08BFKQrFRP7q/6cTuphK35EGaT9thbJD442V83a9w40DmOz4r4DerIOIyk10Hc/isnu0UK
	DiEYIuBlYUULmEPyx
X-Received: by 2002:a05:600c:8b5c:b0:4bc:3860:62db with SMTP id 5b1f17b1804b1-4bdcdf59951mr4079015e9.8.1798553506630;
        Tue, 29 Dec 2026 06:11:46 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm45171487f8f.10.2026.12.29.06.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:11:45 -0800 (PST)
Date: Tue, 29 Dec 2026 14:11:42 +0000
From: Mostafa Saleh <smostafa@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Notify irqfds on EOI even if
 not seen active
Message-ID: <azO_niMqsmot5Cbn@google.com>
References: <20261229125417.3639792-1-smostafa@google.com>
 <20261229125417.3639792-2-smostafa@google.com>
 <sashiko-outbox-291569@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-291569@kernel.org>

On Tue, Dec 29, 2026 at 01:07:50PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: vgic_v3_deactivate() lock-drop race duplicates
>   EOI notifications
> --
> 
> commit 9771e2a62c57d4b0e0ba4ae623fd9a0898766f93
> Author: Mostafa Saleh <smostafa@google.com>
> 
> KVM: arm64: vgic-v3: Notify irqfds on EOI even if not seen active
> 
> This commit adds a from_lr parameter to vgic_v3_fold_lr() and treats an
> interrupt as deactivated when an actual LR signals an EOI maintenance
> interrupt, even if irq->active was not previously observed as set.
> 
> > diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
> > index 65b77fb35be37..38cd21171bcbc 100644
> > --- a/arch/arm64/kvm/vgic/vgic-v3.c
> > +++ b/arch/arm64/kvm/vgic/vgic-v3.c
> 
> [ ... ]
> 
> > @@ -93,7 +93,13 @@ static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
> >  		/* Always preserve the active bit for !LPIs, note deactivation */
> >  		if (irq->intid >= VGIC_MIN_LPI)
> >  			val &= ~ICH_LR_ACTIVE_BIT;
> > -		deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);
> > +
> > +		/*
> > +		 * The guest can ack and deactivate an IRQ between two folds, so
> > +		 * one that was in an LR may never have been seen active.
> > +		 */
> > +		deactivated = (irq->active && !(val & ICH_LR_ACTIVE_BIT)) ||
> > +			      (from_lr && lr_signals_eoi_mi(val));
> >  		irq->active = !!(val & ICH_LR_ACTIVE_BIT);
> 
> [Severity: Medium]
> Can this race with vgic_v3_deactivate() to fire kvm_notify_acked_irq() and
> decrement active_spis twice for the same level-triggered SPI?
> 
> vgic_v3_deactivate() drops irq->irq_lock after checking !irq->on_lr and
> before calling vgic_v3_fold_lr(vcpu, lr, false).  During that window,
> target_vcpu can populate the SPI into a hardware LR:
> 
> CPU0 (target_vcpu)                CPU1
>                                   vgic_v3_deactivate()
>                                     lock(&irq->irq_lock)
>                                     check !irq->on_lr
>                                     lr = vgic_v3_compute_lr() & ~ACTIVE
>                                     unlock(&irq->irq_lock)
> vgic_v3_populate_lr()
>   lock(&irq->irq_lock)
>   load LR (ACTIVE | EOI)
>   irq->on_lr = true
>   unlock(&irq->irq_lock)
>                                     vgic_v3_fold_lr(vcpu, lr, false)
>                                       lock(&irq->irq_lock)
>                                       deactivated = true; irq->active = false
>                                       irq->on_lr = false
>                                       unlock(&irq->irq_lock)
>                                       kvm_notify_acked_irq()
>                                       atomic_dec_if_positive(&active_spis)
> guest deactivates LR
> vgic_v3_fold_lr(vcpu, val, true)
>   deactivated = true              <-- from_lr && lr_signals_eoi_mi(val)
>   kvm_notify_acked_irq()          <-- duplicate notification
>   atomic_dec_if_positive(...)     <-- duplicate decrement
> 
> The duplicate kvm_notify_acked_irq() can race with an incoming re-assert and
> drop a VFIO interrupt, and the extra decrement can bring active_spis to zero
> early and turn off ICH_HCR_EL2_TDIR trapping while another SPI is still
> active.  vgic_v3_fold_lr() also clears irq->on_lr unconditionally when
> from_lr is false, clobbering target_vcpu's live LR tracking.

AFAIU, the core race is pre-existing in vgic_v3_deactivate() which
drops irq->irq_lock between computing the LR value and folding it.
If a vCPU that owns the SPI loads it into an LR inside this window,
it will remain active after the fold has deactivated it.
For example, if the guest deactivates an SPI from a vcpu while it was
active on another vcpu, then deactivates it again from the latter vcpu
and that traps, it will already send another notification. Which is
not something a normal guest will do.

I am not sure what is the best way to fix this, there are many such
scenarios where the guest can tickle the GIC by touching the same
SPI state from multiple vcpus.

> 
> Re-checking irq->on_lr inside vgic_v3_fold_lr() (or holding irq->irq_lock
> across the fold) and only clearing irq->on_lr when from_lr is true would
> close this race.

on_lr can't be re-checked in vgic_v3_fold_lr() as it would also still
race with deactivation it just narrows the window.

I'd be careful around changing the locking of irq->irq_lock, but I can
look into that as a separate fix.

Thanks,
Mostafa

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229125417.3639792-1-smostafa@google.com?part=1
