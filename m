Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001584;
	b=nj+B7EvLLieQTI6ifybml5Yodb0rQKjpTsIPZom2iu5d9BMPk0Bpx+fOiIu/kbYMMsma
	 urNeQ5lK5QEfBOaP36iBuDe7MeliXF/tR6MCdKbYA4In3zSCGORZDem52RyqeAzSQGNai
	 mLwojgA7fVJsv+2JcfBjvkOX0gzK/ktmc2/c+ACVskq0zE/dfi2uuzOZLQI2UgMGxc9ya
	 2M4xIphrSdI3JKpNJhaZNMiiNqlbKNYQWEgLXQWq8/TXAO9YV1Y/2yFNbXLPH5+Csgyx7
	 V592d/IRRGA6PKwXK5K3VxJyYGQvKPE+qL6vXJBYTvWoprQpjQXPHXFLIujnu+QK6uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001584;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W36lTLZPG2DLwaMpWmEQRT5/wy4H3s7ZrhFqBB+7r3k=;
	b=RBIX//9r7t8YfXwhHWjx9LsGrXE+K1amC5iyMrj9VFB5oqeduxjVNCO4HcDXa0CkeNNH
	 Dszm1I3c2mxv0dxWdDmdBX81k0YZo8gSVaQhrSvRVRKYQnjv6ViAxf+5hOmEION5hZeg1
	 3wp8woBKV6wSh+hPlfN8/eSFl+66mhboadEpWz7Ua23/SzX8hyEYdV0nDrKnnjWCzFJQ5
	 MNJRyv4Y8G0M5sSah6dqqvOiVIjdcDPppnPOxqTxffuLlV77acUCaZiO6134L9HKdG+z0
	 E4RqvxNlTKPG1xTt2hEgQ1VmZ6luvCfA2feQT0VCbRWRnJxVOmmBx9rHA2IxQSf6ZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPYySSwP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5428606A31A;
	Wed, 23 Dec 2026 04:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPYySSwP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804F81F000DA;
	Wed, 23 Dec 2026 04:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001584;
	bh=W36lTLZPG2DLwaMpWmEQRT5/wy4H3s7ZrhFqBB+7r3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cPYySSwPOVhdzQ75X56vjE13MEo2eyeKJHJ2l84XWLQpAmRwYeZkzEX6yhC4VzfXQ
	 rKnls4DUX6G9IlXu/zzm9j87tqu14sKs2DGFyU4LUz0MXf6IemJV/TOxNBroCvAOs/
	 02UcN8q3Nddglh9yO9udt1fWYkUoJhQ77LEDsrgXHFzhfvX/OEtjWFQpoTx8qYfsgC
	 DYtfyajmo3Hl4AqaYiEikfp9yKqeGh9G0j+k00LdCOssKoeXnSv1ePQY7lSwpidYDm
	 oJGijVV+DF93A9bPuwCnpN+6USHHnWM31c9V2ctCmDnAPUfzD4ECGgoCITXWlONZNC
	 754QSO3bjM8Kg==
Message-ID: <sashiko-outbox-285537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 83/86] KVM: arm64: pvm: Batch TLB maintenance when
 removing ASID mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-84-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-84-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:53:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: pvm: stage2_unmap_selected_walker() drains batch
  on empty PTEs
- [Low] KVM: arm64: pvm: alloc under mmu_lock in
  kvm_pvm_unmap_shadow_asid()
--

commit ed8f5d5a0c77b7fa23643ac95aaea7611972e039
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Batch TLB maintenance when removing ASID mappings

This commit adds a batching scratch array to kvm_pvm_unmap_shadow_selected()
so that guest ASID invalidations clear leaf PTEs in batches and share a
single ASID TLB flush per batch.

> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index ca529e583f13c..ad9aa951cdf14 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c

[ ... ]

> @@ -1451,15 +1467,30 @@ static int stage2_unmap_selected_walker(const str=
uct kvm_pgtable_visit_ctx *ctx,
> =20
>  	/* Preserve the ordinary walker and its rmap/borrowed-parent hooks. */
>  	unmap_ctx.arg =3D data->pgt;
> +	if (data->batch) {
> +		if (kvm_pte_valid(ctx->old) &&
> +		    ctx->level =3D=3D KVM_PGTABLE_LAST_LEVEL) {
> +			data->batch[data->nr++] =3D unmap_ctx;
> +			kvm_clear_pte(ctx->ptep);
> +			if (data->nr =3D=3D KVM_PVM_UNMAP_BATCH_SIZE)
> +				stage2_unmap_drain(data);
> +			return 0;
> +		}
> +
> +		/* Drop leaf references before checking or freeing a child table. */
> +		stage2_unmap_drain(data);
> +	}
>  	return stage2_unmap_walker(&unmap_ctx, visit);
>  }

[Severity: Medium]
Does stage2_unmap_selected_walker() drain the batch on every empty PTE?

Because kvm_pvm_unmap_shadow_selected() walks with KVM_PGTABLE_WALK_LEAF,
__kvm_pgtable_visit() invokes this callback for every zero PTE.  Those
entries fail kvm_pte_valid(ctx->old) and trigger stage2_unmap_drain() before
stage2_unmap_walker() returns 0 as a no-op.

In sparse user mappings, every unmapped 4 KiB hole cuts the batch short and
issues a full-ASID aside1is flush via __kvm_tlb_flush_vmid, regressing
isolated leaves from the baseline single-page vae1is.  Returning early on
empty uncounted PTEs before draining would preserve batching across holes.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 487bd26858612..1e617834f9198 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c

[ ... ]

> @@ -867,9 +870,13 @@ static void pvm_unmap_selected(struct kvm_pvm_mmu *m=
mu, u64 addr, u64 size,
>  void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 asid)
>  {
>  	struct kvm_arch *arch =3D &kvm->arch;
> +	struct kvm_pgtable_visit_ctx *batch;
>  	size_t i;
> =20
>  	lockdep_assert_held_write(&kvm->mmu_lock);
> +	/* Optional scratch space: allocation failure keeps per-entry TLBI. */
> +	batch =3D kmalloc_array(KVM_PVM_UNMAP_BATCH_SIZE, sizeof(*batch),
> +			      GFP_NOWAIT);
>  	arch->invalidating++;
>  	arch->invalidate_seq++;
>  	for (i =3D 0; i < arch->suser_mmus_size; i++) {
> @@ -877,7 +884,7 @@ void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16 a=
sid)
> =20
>  		if (pvm_asid_matches(user, asid) && user->mmu.pgt)
>  			pvm_unmap_selected(user, 0, BIT_ULL(user->mmu.pgt->ia_bits),
> -					   KVM_PGTABLE_PROT_PVM_GLOBAL);
> +					   KVM_PGTABLE_PROT_PVM_GLOBAL, batch);
>  	}
>  	/*
>  	 * Scan all kernel roots conservatively. Skip roots whose mappings
> @@ -891,10 +898,11 @@ void kvm_pvm_unmap_shadow_asid(struct kvm *kvm, u16=
 asid)
> =20
>  		pvm_unmap_selected(kernel, PVM_SHADOW_S1_KERNEL_BASE,
>  				   BIT_ULL(PVM_GKERNEL_VA_BITS),
> -				   KVM_PGTABLE_PROT_PVM_GLOBAL);
> +				   KVM_PGTABLE_PROT_PVM_GLOBAL, NULL);
>  	}
>  	arch->invalidate_seq++;
>  	arch->invalidating--;
> +	kfree(batch);
>  }

[Severity: Low]
Can this 4 KiB batch allocation and kfree() be moved out of the exclusive
kvm->mmu_lock critical section?

kmalloc_array() runs unconditionally on every trapped guest ASID
invalidation before checking whether any suser_mmus entry matches, extending
VM-wide mmu_lock hold time against concurrent vCPU faults, and GFP_NOWAIT
can fall back to per-entry invalidation under memory pressure.

Its sole caller, kvm_pvm_emulate_tlbi(), takes write_lock(&kvm->mmu_lock) in
sleepable vCPU exit context, so allocating with GFP_KERNEL before acquiring
the lock would avoid both the lock-held allocation and GFP_NOWAIT fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D83
