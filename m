Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741770;
	b=0zHLuzqyJqzNMQsXHmbNeYPw05JKryffWkcmBexO/HDjpalFcM4xA5eTWuor9tkY3MVJ
	 XJAEKcZoILg7pQwGNPL6vRWPXH+PkW5E0P3yaWgLttpqUUPQZ8Oq3iZ+3rWe7XM95Jj/U
	 Vw2Hmjpd0uugCj1mfwAla33poG9wUaztSMmc2ptTpuvV1+OTX/oDsNllG2dRvdtOiqgr1
	 /GPBhTJpGGTLD8hoTaUX50eRN+ScS96qdHc/cRIFdy37NldX5YFq3Bk5y/OefrGhghXSy
	 Nc/AxpWFwvmPjNUeHYFVaFpoJBpFw6FUlHL/K1YC4tM1pCVHEinwzjGExp0Our4n93Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TK8fRq6M+sJ5domx0EYfu6K8tcPFTkkOHPaxyQwlpMg=;
	b=FuXRooUYQ4u9u1B0+ePINgdZK9Nn/621Nw9ZU0dT58On6l/O2VrOwcwml86dT1rjDjU+
	 5s8YHjblEYh9L9Pfv6NrzTov3y79ReRg29zDWBPcBOKRNWYveB/c9xEL8BBxHCQ8uZ5ma
	 iIpztDW7F4PCH3X6xyGa/OwmQFPB8Lo8kZJOdxPOsHgp7IT0yg0t/3HY5vqpVBLxWcLMx
	 kdu3gtXRrwG2S1Selq+5i4JgdUANCxyTlbV6G9HgbUEd1BQcjdux+tN6oxP320i8A2ex+
	 CAoDLK8whsyWh2qozGE8z/JxaWgSil5vNtJy82+eteEf6yfVNXSmZZeZvk/I5YFLxsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pwo9uCzR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E52606A31F
	for <kvmarm@lists.linux.dev>; Thu, 31 Dec 2026 18:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pwo9uCzR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbac6d6ebso510765e9.1
        for <kvmarm@lists.linux.dev>; Thu, 31 Dec 2026 10:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798741767; x=1799346567; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TK8fRq6M+sJ5domx0EYfu6K8tcPFTkkOHPaxyQwlpMg=;
        b=pwo9uCzRvFptkmJcbGHzzoSIiyC2bsz9mgtPISztYVbcHklP3d0YHoOVYzHE/jRTWK
         pmEQCQJ+eMRue9SsHpWYfoywNqdxuACXiW5/dwyddmGtit39mwJxDQktzALlOSRPveND
         bGRC7GecDvXkepmCM2eOI6z0LQf1APOv7PzpFNY6/2Dj6KfEC8KmIEuJTHUMek0MRmPG
         QQ8YAFodaMKi1ceowO5bJ/76BUFJhV+Pa/6YFrzIEyWLeZf+Jsb5JrKSfR6Z+7cdmvEH
         EwX8Q3m7FxI0rMe1t5C/Y7Fv5TlAwgONNOO9v1E30zGIlXwLA5hoLmQIxn9twWT0Oz3i
         Emmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741767; x=1799346567;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TK8fRq6M+sJ5domx0EYfu6K8tcPFTkkOHPaxyQwlpMg=;
        b=Vn3z+5D6AlJl/Ttq4PmnC6niwP2k8psWxax7vLB+9FjJcD0ViYesPsm6Di3YSXktPW
         RgDOVYScAp8KuJjzOzb8Hm8jjD+3WR9O7NJ6Favrn0tp6gAYcDJeIyQDJYGu1iIpq3ol
         g7HkIsTreghHYDSFKXlCBGUpcCe5xwe9+63B4uhaLNuj6oLz1Ly7UzouIE9vgLpyXnL2
         nhzLARH/h1krZr3AXe+IeivhU+UkVjsdETX18Q+7tr1DPhZWfVZ6Pqy4cQWsCEgljLDw
         Ez62TalGg20e+vPIzLuzTn3bDBGyjruspcP6SYjBB7jXWc2OAds076CeZS+BTmDN9x+e
         ge0Q==
X-Forwarded-Encrypted: i=1; AL+hErExbU59IOqBGmDory7n8FFRDK0uD0SisE+4lbRDAQkat2ys9BFdy91w6UjXxcdkgvPzF3OUjEs=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDm+eORs90aERQmfy9cwzjkcVC6qC8KPd23Qn2C2M2egGz6kfC
	DSDT1Y9NFsRl9B5jmqNbIT1VvHELcUR63XXek2nwJ1Aq91FwstfeScp8bDPRoKdl2A==
X-Gm-Gg: AZFdTZcEXK4+CjS7QPg0KclIiPDfSPp89jmLi9/Vdx5koUjYuSGkDzTZwiaRjThG9F4
	X4gKrP8u2/lJzOp2hbCPOTPOhT3kblIkN6eWUWVj4FBtctbwTLe+KyUuwie9IHW/7Jolpv4ktSo
	d2TaPFDiiL/wOuFfV+JSSqdtal6QiyrlgiNIL0Iexm9ImJvoFivH6SY3OrjOn/eg8dgc0soHCcb
	lg7I5ffOsyvqDjWEYvEbN0Z3CQjZrJGshmJy5IC8I3/Jvf9xR812fOzMRLv8n5AA1xH1jLukjot
	A+k7CNd/hcWU1okZmtX9vifYreVmeJSeI0uB6ZFeQkYT2WHfZkE/vscugHo/wvcTzY1vKbky8J3
	Vmw6JdG1vnDVHJnleyyZIWjOLpOcSqRJ0KTNZPZLP8vJbZ3ftsPUblD84Yy7/M/yzVQTowDJQkg
	m2FuxBa+RTpLKuz854rGPfzBoW9mOklUurk/SPybUhKFJPHSJYNZ6EfDJH0KWIoqx4G69IcEDr4
	wICJTh9R1QoO5AeYpxoT3ZD0/KQI+hEfZPUEzyPlgNrnNktICdDnjCJCDEnOu3AvLsIE33ddnRG
	UdJY46oOJJVQNjWrGAp7EAyZ1yockzB2JN2sFo1Vgq1FOyZz8GRl/zAWlfZxp2eZKQjr9bgSLga
	TwgWYhr4YwgLzwD2Q
X-Received: by 2002:a7b:c34c:0:b0:4bd:bae4:b9b9 with SMTP id 5b1f17b1804b1-4bdceadb517mr4999195e9.16.1798741766901;
        Thu, 31 Dec 2026 10:29:26 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm492022175e9.4.2026.12.31.10.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:29:25 -0800 (PST)
Date: Thu, 31 Dec 2026 18:29:21 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kselftest@vger.kernel.org, oupton@kernel.org,
	fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com,
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org,
	mark.rutland@arm.com, suzuki.poulose@arm.com, seanjc@google.com,
	pbonzini@redhat.com, shuah@kernel.org,
	Punit Sharma <punitsharmas@google.com>
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Notify irqfds on EOI even if
 not seen active
Message-ID: <azafAQ32iHoLMS6M@google.com>
References: <20261229125417.3639792-1-smostafa@google.com>
 <20261229125417.3639792-2-smostafa@google.com>
 <87pkuhfsn6.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87pkuhfsn6.wl-maz@kernel.org>

On Thu, Dec 31, 2026 at 02:10:05PM +0000, Marc Zyngier wrote:
> On Tue, 29 Dec 2026 12:54:16 +0000,
> Mostafa Saleh <smostafa@google.com> wrote:
> > 
> > When a level-triggered SPI is injected into a VM, the guest can ack and
> > deactivate it within the same vCPU run. This raises a maintenance
> > interrupt, which exits the guest. kvm_vgic_sync_hwstate() then calls
> > vgic_fold_state() and vgic_v3_fold_lr_state(), which inspects each LR
> > in vgic_v3_fold_lr(). If the guest has handled the interrupt, this
> > calls kvm_notify_acked_irq() to lower the virtual line and trigger
> > resampling, so that VFIO unmasks the physical interrupt.
> > 
> > KVM decides whether the interrupt was deactivated with:
> > 
> >   deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);
> > 
> > However, the LR state is only copied to irq->active when the LRs are
> > folded, so KVM misses that the interrupt was briefly active during the
> > last vCPU run. The notification is then skipped, so the virtual line
> > stays asserted and KVM injects the same interrupt again after each EOI.
> > This repeats until an unrelated exit, such as a host timer tick, lands
> > between the guest's ack and EOI and lets KVM see the interrupt active.
> > Until then, VFIO keeps the physical interrupt masked, so the next
> > device interrupt is delayed.
> > 
> > Also treat an interrupt as deactivated if it was in an LR that now
> > signals an EOI maintenance interrupt. Emulated deactivations, such as a
> > trapped DIR write, still check irq->active. Add an argument to
> > vgic_v3_fold_lr() to tell the two apart, as checking irq->on_lr instead
> > is racy: vgic_v3_deactivate() drops irq->irq_lock before folding, so
> > another vCPU can load the interrupt into an LR in between and cause a
> > spurious notification.
> > 
> > Fixes: 1c3b3cadcd69 ("KVM: arm64: GICv3: Add SPI tracking to handle asymmetric deactivation")
> > Reported-by: Punit Sharma <punitsharmas@google.com>
> > Signed-off-by: Mostafa Saleh <smostafa@google.com>
> > ---
> >  arch/arm64/kvm/vgic/vgic-v3.c | 16 +++++++++++-----
> >  1 file changed, 11 insertions(+), 5 deletions(-)
> > 
> > diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
> > index 65b77fb35be3..38cd21171bcb 100644
> > --- a/arch/arm64/kvm/vgic/vgic-v3.c
> > +++ b/arch/arm64/kvm/vgic/vgic-v3.c
> > @@ -71,7 +71,7 @@ static bool lr_signals_eoi_mi(u64 lr_val)
> >  	       !(lr_val & ICH_LR_HW);
> >  }
> >  
> > -static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
> > +static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val, bool from_lr)
> >  {
> >  	struct vgic_irq *irq;
> >  	bool is_v2_sgi = false;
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
> >  
> >  		/* Edge is the only case where we preserve the pending bit */
> > @@ -153,7 +159,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
> >  	DEBUG_SPINLOCK_BUG_ON(!irqs_disabled());
> >  
> >  	for (int lr = 0; lr < cpuif->used_lrs; lr++)
> > -		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr]);
> > +		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr], true);
> >  
> >  	cpuif->used_lrs = 0;
> >  	if (!irq)
> > @@ -189,7 +195,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
> >  		if (lr & ICH_LR_HW)
> >  			vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
> >  
> > -		vgic_v3_fold_lr(vcpu, lr);
> > +		vgic_v3_fold_lr(vcpu, lr, false);
> >  		eoicount--;
> >  	}
> >  }
> > @@ -286,7 +292,7 @@ void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
> >  	if ((lr & ICH_LR_HW) && !vgic_state_is_nested(vcpu))
> >  		vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
> >  
> > -	vgic_v3_fold_lr(vcpu, lr);
> > +	vgic_v3_fold_lr(vcpu, lr, false);
> >  
> >  put:
> >  	vgic_put_irq(vcpu->kvm, irq);
> 
> This doesn't feel quite right. There is no reason why the folding
> process should be any different based on how we deactivate an IRQ, be
> it by trapping or normal handling.
> 
> I think the correct way to deal with this is to not take the
> transition into account at all when it comes to performing the
> notification. After all, having the LR in an invalid state with the
> EOI bit set is a clear indication of the need for notification.
> Funnily enough, this is exactly what GICv2 does already. In this case,
> it is the handling of active_spi that is totally wrong. See below for
> what I think is the correct approach.

Thanks Marc! And sorry for the mess before the new year.

That fixes the regression here. I had looked into the same approach,
but Sashiko reported locally that a duplicate DIR write for an SPI that
is already inactive, but still on an ap_list, sends a spurious
notification. That is why I added the bool argument.

Here the exact report:
  Can removing the deactivated check here cause vgic_v3_deactivate() to
  deliver spurious ack notifications for an already-inactive level SPI?
  Under irq->irq_lock, vgic_v3_deactivate() checks irq->vcpu and !irq->on_lr
  but not irq->active.  If a non-HW level SPI is still on target_vcpu's
  ap_list after a prior deactivation (before target_vcpu processes
  KVM_REQ_VGIC_PROCESS_UPDATE to prune it), a duplicate ICC_DIR_EL1 write
  synthesizes an LR via vgic_v3_compute_lr() & ~ICH_LR_ACTIVE_BIT.
  Because vgic_v3_compute_lr() always sets ICH_LR_EOI for non-HW level
  interrupts, lr_signals_eoi_mi() returns true and vgic_v3_fold_lr() calls
  kvm_notify_acked_irq() -> irqfd_resampler_ack().  That extra line
  de-assertion can race with a device re-asserting the line and drop a real
  interrupt.

Sashiko also flagged on:

> +		if (deactivated)
> +			atomic_dec_if_positive(&vcpu->kvm->arch.vgic.active_spis);

With an edge SPI that is raised again while
active, a DIR write from another vCPU no longer deactivates the second
instance. I haven't repro this one though, but I can look into it
further:

Here is the exact report:
  Can decrementing active_spis on every deactivated SPI fold drop the
  refcount prematurely and clear ICH_HCR_EL2_TDIR while SPIs are still
  active?
  vgic_queue_irq_unlock() only increments active_spis when an SPI is first
  added to a vCPU's ap_list (when irq->vcpu is NULL).  Re-injecting an SPI
  already on an ap_list returns early without incrementing active_spis
  again.
  If an edge-triggered SPI is activated and re-triggered while still on the
  ap_list, vgic_v3_compute_lr() loads it as Pending+Active.  When the guest
  deactivates the first instance, vgic_v3_fold_lr() sees deactivated == true
  with ICH_LR_PENDING_BIT still set and decrements active_spis even though
  the SPI stays on the ap_list.
  Repeated cycles while on the ap_list decrement active_spis multiple times
  for a single increment, which can drive active_spis to 0 while this or
  another SPI is still active.  Other vCPUs in vgic_v3_configure_hcr() then
  clear ICH_HCR_EL2_TDIR, so asymmetric ICC_DIR_EL1 deactivations in
  EOIMode=1 stop trapping to EL2 and leave SPIs stuck active.  Pairing the
  decrement with ap_list removal under the same
  vgic_model_needs_bcst_kick() && vgic_valid_spi() predicate would keep the
  refcount balanced.


> 
> Additionally, the use of MMIO-based deactivation should result in the
> same notification process.

Sashiko reports an out-of-bound access in:
KVM: arm64: vgic: Notify deactivation from a write to GICD_ICACTIVER
notify is only masked in the last branch of vgic_mmio_change_active(),
so it stays set for the HW-mapped timer PPI, and kvm_notify_acked_irq()
is called with pin = 27 - 32.

Which I can repro by running a VM:
[  309.584079] Unable to handle kernel paging request at virtual address fff00004c1453fec
[  309.584140] Mem abort info:
[  309.584150]   ESR = 0x0000000096000005
[...]
[  309.594203] pstate: 21402005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[  309.594759] pc : kvm_irq_map_chip_pin+0xc/0x14
[  309.595719] lr : kvm_notify_acked_irq+0x3c/0xa8
[  309.596072] sp : ffff8000848eb800
[  309.596352] x29: ffff8000848eb800 x28: 0000000008040000 x27: 0000000090000000
[  309.596959] x26: fff00000cb99e9b8 x25: 0000000000000001 x24: fff00000c145a360
[  309.597503] x23: 0000000000000000 x22: 0000000000000000 x21: 00000000fffffffb
[  309.598074] x20: 0000000000000001 x19: fff00000cb99e000 x18: 000000000000002d
[  309.598786] x17: 000000000000002e x16: 000000000000000c x15: 000000000000000f
[  309.599396] x14: 0000000000000000 x13: fff00000c11f5880 x12: fff0800172fe3000
[  309.599999] x11: ffffc1ffbf757c50 x10: 0000000000000001 x9 : 0000000000000000
[  309.600581] x8 : fff00000c1454000 x7 : 0000000000000000 x6 : 0000000000000008
[  309.601162] x5 : fff00000c145c270 x4 : ffff8000800b1fb4 x3 : 0000000000000000
[  309.601739] x2 : 00000000fffffffb x1 : 0000000000000000 x0 : fff00000cb99e000
[  309.602485] Call trace:
[  309.602844]  kvm_irq_map_chip_pin+0xc/0x14 (P)
[  309.603602]  vgic_mmio_change_active+0x178/0x190
[  309.604071]  vgic_mmio_write_cactive+0xc8/0x158
[  309.604458]  dispatch_mmio_write+0x14c/0x188
[  309.604828]  __kvm_io_bus_write+0x16c/0x1b4

This diff fixes it:

diff --git a/arch/arm64/kvm/vgic/vgic-mmio.c b/arch/arm64/kvm/vgic/vgic-mmio.c
index f9b5c4a2615c..c7c37bdb547c 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio.c
@@ -551,6 +551,8 @@ static void vgic_mmio_change_active(struct kvm_vcpu *vcpu, struct vgic_irq *irq,

        raw_spin_lock_irqsave(&irq->irq_lock, flags);

+       notify &= !active && irq->active && vgic_valid_spi(vcpu->kvm, irq->intid);
+
        if (irq->hw && !vgic_irq_is_sgi(irq->intid)) {
                vgic_hw_irq_change_active(vcpu, irq, active, !requester_vcpu);
        } else if (irq->hw && vgic_irq_is_sgi(irq->intid)) {
@@ -564,7 +566,6 @@ static void vgic_mmio_change_active(struct kvm_vcpu *vcpu, struct vgic_irq *irq,
                u32 model = vcpu->kvm->arch.vgic.vgic_model;
                u8 active_source;

-               notify &= !active && irq->active && vgic_valid_spi(vcpu->kvm, irq->intid);
                irq->active = active;

                /*


> 
> I've pushed out a branch at [1] with both fixes. It'd be great if you
> could update the test to deal with both deactivation paths.

Sure. The test is already on the branch, do you want the other case on
top or folded into the existing patch?

Thanks,
Mostafa
