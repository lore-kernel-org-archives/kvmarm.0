Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468349;
	b=m85+K6SKdP/nkdlZ/cxAPArmNad948hQnkqy8QMjTm2K9+TYiEPAQIvzu2+F0q4MvOzE
	 Vdg3HERmzYJn+wEI83q3L9LD4Gl6pvrZnfSRluChvZ1zwWixpM25X2BvpOM4mnJGz0uD1
	 +z8rGqGpfHbe2zitnpRhF3qqcFUnM7DIDJ6v2JF6y81pLjyib/Y6+CPVuiM02AZzv6c+k
	 GQcZuGBOOj7TVHAbj2V2vbor7rSA1FLDKBne3rk54TBqXLnbXgV4/3GJkpT3M0UF/xGkA
	 W9yCwyGvL1NH1A7Psgp70hGQSsSWdm18IgGs10IDnvqYJvToutgsfv7kRYMu1FOFuJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FyXIbqhCGVcTs/3A1tNAnlDzGuMHMPt1CPwSLempbXg=;
	b=42/0PGLZU9mkj3NNm99pS8lsEiC9SJYN4AXZhzfjPoDm7cPzWlQ74q4773J6dqRNcEt+
	 LSz8hT4+OCayiwDDIHSr5TOtROkGKogydiIXPw7cI3N2M1CQ4H7XgRyse5LhtJqw0H6Fm
	 GIIHNDOMLiTw+9jCkV7F9Xy+e/ZRKdYlMYwHLpx8QM9xoMLi9X8QquORjv7ZcKBhVEU7a
	 gmDABjIXUNgLl8XK5xAv88Wd/YUKaxUcqLBlNntvax38/zWfypohnCFhc1NPK9U6oossp
	 lgKw9+DcpBZ72x5uK0VUeeXI6BkX59IEnacV7toEn5UodXbHRY998ijGm/5G72mFRiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3yXYJt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A44606A322;
	Sat,  5 Dec 2026 10:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3yXYJt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC561F0092B;
	Sat,  5 Dec 2026 10:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468349;
	bh=FyXIbqhCGVcTs/3A1tNAnlDzGuMHMPt1CPwSLempbXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W3yXYJt8K1mRtiKhck5R/tglj4e19g4gV1GMeOrYXW0z10unbdiaah+Yk+8UUIVt0
	 +qSdTtrEhWBrhtnmACwWw+ZzSmy7c5DDAiIuwvcgDAQ4oM04wNzzXA4G1yZR2dg09o
	 tPqwXuntijnwoXQGXOqomi2q0zU2gN0ioco5sZUj0dSVzj/1MkKy8EyoTpQ5Uaqy6x
	 6HOgwk8hbU/tMd9nt91mBh4DQKl52dalbcj+fIWlz69FWPC1OFmVj+qdmtFNgDu2tn
	 3SBbUrmeTF8zUfb2YrILz3fVNl3zvs+/NGiANuAqY6cIyicsxu9bT6TSK+SasMb+oe
	 Q7YrZuuYTV01A==
Message-ID: <sashiko-outbox-251436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 5/5] KVM: arm64: vgic: Linearise AP list pruning
 process
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261205104138.1432063-6-maz@kernel.org>
References: <20261205104138.1432063-1-maz@kernel.org>
 <20261205104138.1432063-6-maz@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 10:59:08 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: stale comments and dead ERR_PTR checks in
  vgic_predict_target()
--

commit 34d7e9e81e799490c8587c29f8e79093813a7602
Author: Marc Zyngier <maz@kernel.org>

KVM: arm64: vgic: Linearise AP list pruning process

This commit backports the linearised AP list pruning algorithm, moving
IRQs that need migration onto a local culling list before re-dispatching
them to their target vCPUs one ap_list_lock at a time.

> diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
> index 9a6e2eab84278..79348032054f2 100644
> --- a/arch/arm64/kvm/vgic/vgic.c
> +++ b/arch/arm64/kvm/vgic/vgic.c
> @@ -625,6 +625,26 @@ int kvm_vgic_set_owner(struct kvm_vcpu *vcpu, unsign=
ed int intid, void *owner)
>  	return ret;
>  }
> =20
> +/*
> + * This helper checks the target *and* does the laundry, nuking the irq =
off
> + * the ap_list when necessary, and doing the refcount drop on LPIs. -ENO=
ENT
> + * is returned when LPI release is warranted.
> + */
> +static struct kvm_vcpu *vgic_predict_target(struct kvm *kvm, struct vgic=
_irq *irq)
> +{
> +	struct kvm_vcpu *target;
> +
> +	lockdep_assert_held(&irq->irq_lock);
> +
> +	target =3D vgic_target_oracle(irq);
> +	if (!target) {
> +		list_del(&irq->ap_list);
> +		irq->vcpu =3D NULL;
> +	}
> +
> +	return target;
> +}

[Severity: Low]
Should this comment and the kvm parameter be updated for the backport?
Because vgic_put_irq() was moved to the callers in this tree,
vgic_predict_target() no longer drops the LPI refcount, never returns
-ENOENT, and does not use kvm.

For the same reason, vgic_prune_ap_list() still carries a stale comment
about getting an error back when an LPI is deleted, and both call sites
retain dead IS_ERR_OR_NULL(irq_target) checks where !irq_target would
suffice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205104138.1432=
063-1-maz@kernel.org?part=3D5
