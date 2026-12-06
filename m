Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566988;
	b=ohzCqp1jKQ65iCe94K6pgnffuPmeEyGEmpP0FpsI+5MmRQwqP3oHlEJCHnDk4zzyVbAz
	 g+DuhiAOSeDA5J/mlkVcyHcyurComJImBmbHhHnUTV+S0XDjn/zTGiYrtnmVdRS9gqElN
	 kiaUz8sGR/d7NkU8J8scHxP6e1bSTvx0Qa86iLUyZDiZn0AF38SLpzPDt4nh/t9xnHImt
	 gCTDmqCXf8NTtbQO4hrB5ZBkvP9wqgyY5tMX0pHBvzFVwWBSa4km/GhmaQIdQEYEUF+v+
	 5B+CVcZBZBqnyU+35wzPFBAGJJbtGThMFEXuaprRw2Y6J9udUvhJnXUH7ib+T2QBAQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UE2FtZOzg8qe9Y1mhLzRIpfdm03oKd+grTkSXwvgJO0=;
	b=CEOD2smqEN40eBMPmdqbfQjc3q5g66Br9P6MQIVHGSJnTdKGgHQXIcdjx7byFJYcWA3B
	 Xa62mRUlqD9KAbUaW9C0xz0hG8GZvlZ46oQY1FDi0vkR7qAFRXb2F10TkFS+VLojfPdU7
	 a3z1lAS1rdz9awf1ewo3VGSiBHy1t3cyx+xK4Dlzc9L/D+Z0Yh8qJ0F6f/svDI1C01fTJ
	 MnPAgWoue9CwsmaEZXl4Xjwv/nQh4GO7Liz1K9r1k3JyzvDsQwzKGaqx1R4/7eji43mw3
	 NeaxHC8XzdNhebX9J6IyJ9Wz+FGKuScRoKX5W6BZTiEdDVoeu8etX0a8cT/rxBEZGLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Libpets2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5959B606A31F;
	Sun,  6 Dec 2026 14:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Libpets2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC4A71F0092B;
	Sun,  6 Dec 2026 14:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566988;
	bh=UE2FtZOzg8qe9Y1mhLzRIpfdm03oKd+grTkSXwvgJO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Libpets2aZndpCfsVEM1YWL+1bqxe0SzRyhPx9EKj1wtz417uigLJbdOWqvg4JYdA
	 2IyOW1Ns88zSjla0zJ4eztmUNh/VtApl+6mVivJr09OhEG7Crl/B3cMktxuoVCfhoV
	 iVGRHNRemTio9flep0YEA1PavfuMAu71gUzF1i/Z6yoyRuez/KkeVUxeFT0zSiFyUf
	 roXTI4FY7myjkBygPXewiSrW5Piz38vfe5FDO6QM7DfRNSHE/xIWmjiJwomenGgxkU
	 sP92ZltvdO6O+OcOBp8qLzduVq2p0nW8coetCW7ygXgm5mo3O6eDfl4EK5gh6ja1hd
	 xypUqAXnzak9Q==
Message-ID: <sashiko-outbox-252480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] KVM: arm64: vgic: Queue pending interrupts when
 the distributor is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206135354.1519499-6-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
 <20261206135354.1519499-6-justin.he@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:23:07 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: vgic: vgic_queue_pending_irqs() queues LPIs with
  EnableLPIs clear
- [Medium] KVM: arm64: vgic: vgic_queue_pending_irq() skips mapped level
  IRQ resampling
- [Low] KVM: arm64: vgic: missing Fixes trailer on bug-fix commit
--

commit 65ab59e09b2b4294329c8275c907d3ffb182de7d
Author: Jia He <justin.he@arm.com>

> KVM: arm64: vgic: Queue pending interrupts when the distributor is enabled
>
> While the distributor is disabled, vgic_target_oracle() returns NULL,
> so vgic_queue_irq_unlock() does not put pending interrupts on any
> ap_list. Enabling the distributor later only kicks vCPUs and never
> re-queues them.
>
> A level interrupt whose line stays high is then never delivered because
> vgic_validate_injection() drops repeated injections. The virtual timer
> PPI similarly stays active on the host and stops firing until
> reprogrammed, and an LPI stays pending until another MSI arrives.
>
> When the distributor transitions from disabled to enabled (via a guest
> or userspace write), walk private interrupts, SPIs, and LPIs and queue
> any pending ones. vgic_queue_irq_unlock() skips already-queued,
> disabled, or non-pending interrupts and kicks the target vCPU. LPIs are
> looked up with vgic_get_irq() to avoid racing with teardown.
>
> Signed-off-by: Jia He <justin.he@arm.com>

[Severity: Low]
This looks like a bug fix for interrupts latched while the distributor is
disabled.  Should this include Fixes: tags, such as:

  Fixes: 81eeb95ddbab ("KVM: arm/arm64: vgic-new: Implement virtual IRQ inj=
ection")
  Fixes: 2b0cda878965 ("KVM: arm/arm64: vgic-new: Add CTLR, TYPER and IIDR =
handlers")
  Fixes: fd59ed3be17e ("KVM: arm/arm64: vgic-new: Add GICv3 CTLR, IIDR, TYP=
ER handlers")

[ ... ]

> diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
> index bea848c93a990..ff84bf7a0a07b 100644
> --- a/arch/arm64/kvm/vgic/vgic.c
> +++ b/arch/arm64/kvm/vgic/vgic.c
> @@ -1288,6 +1288,44 @@ int kvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcp=
u)
>  	return pending;
>  }
> =20
> +static void vgic_queue_pending_irq(struct kvm *kvm, struct vgic_irq *irq)
> +{
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&irq->irq_lock, flags);
> +	vgic_queue_irq_unlock(kvm, irq, flags);
> +	vgic_put_irq(kvm, irq);
> +}

[Severity: Medium]
Can this deliver a spurious interrupt for a mapped level-triggered IRQ
whose physical line dropped while the distributor was disabled?

If a directly mapped virtual timer PPI fires while dist->enabled is false,
irq->line_level is set to true without placing the IRQ on ap_list_head.
If the guest then masks or reprograms the timer before enabling the
distributor, irq->line_level stays stale and a spurious IRQ is injected.

vgic_mmio_write_senable() handles vgic_irq_is_mapped_level() by resampling
the physical line and clearing physical active state if the line dropped.
Since kvm_arch_timer_get_input_level() uses kvm_get_running_vcpu(), doing
this across all vCPUs would need target-vCPU-aware sampling.

[ ... ]

> +	xa_for_each(&dist->lpi_xa, intid, lpi) {
> +		irq =3D vgic_get_irq(kvm, intid);
> +		if (irq)
> +			vgic_queue_pending_irq(kvm, irq);
> +	}
> +}

[Severity: Medium]
Will this queue and inject LPIs onto a vCPU whose GICR_CTLR.EnableLPIs is
clear?

When an MSI latches irq->pending_latch =3D true while dist->enabled is
false, the LPI is not placed on ap_list_head.  If the guest then clears
GICR_CTLR.EnableLPIs via vgic_mmio_write_v3r_ctlr(),
vgic_flush_pending_lpis() only walks ap_list_head and leaves
irq->pending_latch set.

Enabling the distributor later runs this loop, and vgic_target_oracle()
only checks dist->enabled, not vgic_lpis_enabled(irq->target_vcpu).  The
LPI is then queued and delivered to a redistributor with LPIs disabled, or
replayed after LPIs are re-enabled.

Because vgic_mmio_write_v3r_ctlr() does not hold kvm->arch.config_lock, a
concurrent GICR_CTLR disable can also race with this loop and leave an LPI
queued on the paused vCPU.  Checking vgic_lpis_enabled(irq->target_vcpu)
for LPIs in vgic_target_oracle() and clearing unqueued pending_latch in
vgic_flush_pending_lpis() would close both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135354.1519=
499-1-justin.he@arm.com?part=3D5
