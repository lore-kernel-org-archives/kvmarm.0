Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000678;
	b=cGko5UVWmtt8E3Q0JOiog9XTDZlfZXN5V1OqAnmRTyZ4BwxzuMgWb28q9IlNk7RuILV/
	 zQkWbi+UEiqXQ9NDpmnu8UiR1YL6nVlx6xae1sGL4MSV/wxzvhhxkjJUU95tfWBOCwF+y
	 CkjK3pLGXU2Cd6XcgZW6DXnY1ZJn13HoHpBKskYVwdCfyzxmA345QhPwHpghlILE9yOsn
	 aZJORUBwatfv2nxHoAQHMjIeIh0W4IUGG5zzLgFZLVfQSgkLYsf2w+zYb9/yIgvyl0D38
	 Laa2yhrffdNjdOSKsVEgckPa+VLUg1l7evSNlXRN8xr2BajOAcnOcvQHAgmCI5AGkjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0K07Vc7kQ9IVf6J+vw4O+PUnC+EBoGBSwU7NP3UZAZY=;
	b=0BjykM+ODvMI5XPMmZp+/C8hP6UiberxNi15B0+r3N5vHGtBcmy73mpoL0kFROKEtJEv
	 wAKX8zlBUDDtWDvN7I/OzlfemeSnsjPtTNcjTu3VpKLhzhxxYj0LrxXVGQWdr6+rWdCgF
	 tcKBnGfL0+kjOWOYS0bE0cl6qUcRDoiK9G/6sTnowSnrSTUXudG9CtF1/NLis5+s9jWFC
	 h0CR9v5U8WjCFcn6IjFN8cTrlXMLt6i5wFd3gmD4vj2KfyKUdsKbmx1dQl5j4jMyp5dw+
	 VAzzVtB/CUqiiVbUvduBqyISK0EdIf2u6lBH9pGP+zixNlhIFplIv/r0LUUsC3L5Ocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDnpQLkm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3831606A33A;
	Wed, 23 Dec 2026 04:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDnpQLkm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BB161F000D9;
	Wed, 23 Dec 2026 04:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000678;
	bh=0K07Vc7kQ9IVf6J+vw4O+PUnC+EBoGBSwU7NP3UZAZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nDnpQLkmN2tuEOIZmvhoEH4vw3PudDKmpX5c/7Z4e/bDYX6Fuyb+kShPeMLF+HA4J
	 RRy7bcqM6JbmoqrjeRKJhECb9iVyF3f7dnbYC7ayEnno5xAELIw+u14DtgNW0ioJig
	 ZSUO4/v2kz7HWC02tkMo8NA+KT04Bf4/jDc59LpctjbV4AvtLvEgDHSexCTorFPCpT
	 5b/FnHWjarHq+gx3ePuWrkY0POAHgPcKNz4UTx/NH+4RaXtQaJAB/dyHWMbdbsNGA2
	 E/5JEtrPfGKBuMR2RoKwAP4a/liuzn9x0hr3dPU8JK7FyoOG0RBKSE1PSU9DkePUnm
	 2lRCF49vFQ0FQ==
Message-ID: <sashiko-outbox-285511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 59/86] KVM: arm64: pvm: Emulate basic EL1 TLBI
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-60-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-60-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:37:57 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] KVM: arm64: pvm: guest TLBI causes non-preemptible broadcast
  TLBI/cache storm
- [Medium] KVM: arm64: pvm: pvm_unmap_mmu() walks 128 TiB in 1 GiB steps
  per user MMU
- [Medium] KVM: arm64: pvm: guest TLBI triggers multi-vCPU mmu_lock
  -EAGAIN spin thrash
- [Low] KVM: arm64: unmarked invalidate_seq writes in pvm_unmap() and
  pvm_wp_all()
- [Low] KVM: arm64: pvm: unconfirmed Rt !=3D 31 check for TLBI VMALLE1* in
  tlbi.c
--

commit bcd6cfa0bbdeadba2d33c4d65d4cc582a3c3d7a9
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate basic EL1 TLBI operations

This commit adds an instruction matcher and handler for local and Inner
Shareable base EL1 TLBI operations in PVM mode, discarding guest user and
kernel shadow mappings while preserving the identity mapping used with the
guest MMU disabled.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 5e749ee109744..d624b2c1150eb 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c

[ ... ]

> @@ -642,9 +642,20 @@ void kvm_pvm_unmap_all(struct kvm *kvm, bool may_blo=
ck)
>  		pvm_unmap_mmu(mmu, may_block);
>  		pvm_put_mmu(mmu);
>  	}
> -	kvm_stage2_unmap_range(&kvm->arch.mmu, 0,
> -			   min_t(u64, kvm_phys_size(&kvm->arch.mmu),
> -				 PVM_SHADOW_S1_KERNEL_BASE), may_block);
> +	if (identity)
> +		kvm_stage2_unmap_range(&kvm->arch.mmu, 0,
> +				   min_t(u64, kvm_phys_size(&kvm->arch.mmu),
> +					 PVM_SHADOW_S1_KERNEL_BASE), may_block);
>  	arch->invalidate_seq++;
>  	arch->invalidating--;
>  }

[Severity: Low]
Is this plain increment of arch->invalidate_seq a KCSAN data race with the
lockless reader in pvm_handle_guest_abort()?

pvm_handle_guest_abort() reads READ_ONCE(kvm->arch.invalidate_seq) without
holding kvm->mmu_lock, while pvm_unmap() (at both start and end, and
similarly pvm_wp_all()) updates arch->invalidate_seq with unmarked
increments whenever a guest vCPU traps an EL1 TLBI.  Using
WRITE_ONCE(arch->invalidate_seq, arch->invalidate_seq + 1) in these writers
would pair with the lockless reader.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
> new file mode 100644
> index 0000000000000..05d6b1a9f2906
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/tlbi.c
> @@ -0,0 +1,34 @@

[ ... ]

> +	/* Base EL1 operations; range and OS extensions are not advertised. */
> +	if (!is_pvm_mode() || !vcpu_mode_priv(vcpu) ||
> +	    !aarch64_insn_is_tlbi(insn) || sys_reg_Op1(insn) !=3D 0 ||
> +	    sys_reg_CRn(insn) !=3D 8 || (crm !=3D 3 && crm !=3D 7) ||
> +	    !(op2 <=3D 3 || op2 =3D=3D 5 || op2 =3D=3D 7))
> +		return 0;

[Severity: Low]
Does the AArch64 architecture require TLBI VMALLE1 (crm =3D=3D 7, op2 =3D=
=3D 0) and
TLBI VMALLE1IS (crm =3D=3D 3, op2 =3D=3D 0) encodings with Rt !=3D 31 in bi=
ts [4:0] to
be undefined rather than permitted or constrained unpredictable?

This rests on an architecture detail that could not be confirmed from the
kernel source.  Because PVM decodes the raw instruction in software here, if
Rt !=3D 31 must trap as undefined, kvm_pvm_emulate_tlbi() will instead acce=
pt
the encoding, flush shadows, and advance PC rather than returning 0 to inje=
ct
an undefined exception.

> +
> +	/* Discard software translations too, or hardware can refill stale data=
. */
> +	write_lock(&vcpu->kvm->mmu_lock);
> +	kvm_pvm_unmap_shadows(vcpu->kvm, true);
> +	write_unlock(&vcpu->kvm->mmu_lock);

[Severity: High]
Can a single guest EL1 TLBI trigger a multi-second non-preemptible broadcast
TLBI and cache-clean storm under write_lock(&kvm->mmu_lock)?

kvm_pvm_unmap_shadows() calls pvm_unmap_mmu() -> kvm_stage2_unmap_range() ->
stage2_apply_range(), which processes a full 1 GiB range before checking
cond_resched_rwlock_write(&kvm->mmu_lock).  Because PVM forces all shadow
leaves to 4 KiB pages, a guest aliasing a single 4 KiB page across 1 GiB of
VA space populates 262,144 leaf PTEs and 513 table PTEs in one chunk.

Since stage2_unmap_defer_tlb_flush() returns false in PVM mode, every
unmapped leaf and freed table PTE fires a synchronous broadcast TLBI
(even on skern_mmus after kern_pgd was already detached and flushed), and
stage2_unmap_walker() runs dcache_clean_inval_poc() on every unmapped RAM
page.  This lets an untrusted guest risk host softlockups, RCU stalls, and
host-wide interconnect degradation from a single TLBI VMALLE1 or VMALLE1IS.

[Severity: Medium]
Does pvm_unmap_mmu() walk all 128 TiB of each user shadow MMU in fixed 1 GiB
steps even when the page tables are empty?

For a 48-bit guest, pvm_unmap_mmu() passes BIT_ULL(47) to
kvm_stage2_unmap_range().  With 4 KiB pages, stage2_range_addr_end() steps =
in
1 GiB chunks, so stage2_apply_range() runs 131,072 calls to
kvm_pgtable_stage2_unmap() and cond_resched_rwlock_write() per user shadow
MMU without skipping empty level-0 PGD entries.

Across suser_mmus_size (8 per vCPU by default, or over 16 million iterations
on a 16-vCPU guest), a single TLBI VMALLE1 or VMALLE1IS causes severe VM-ex=
it
latency spikes while holding arch->invalidating non-zero and stalling all
vCPUs.

[Severity: Medium]
Does holding arch->invalidating non-zero across pvm_unmap() cause sibling
vCPUs to spin-thrash kvm->mmu_lock?

CPU0 (TLBI vCPU)                   CPU1 (sibling vCPU)
pvm_unmap()
  write_lock(&kvm->mmu_lock)
  arch->invalidating++
  stage2_apply_range()
    cond_resched_rwlock_write()
      write_unlock(&kvm->mmu_lock)
                                   kvm_arch_vcpu_ioctl_run()
                                     kvm_pvm_vcpu_select_mmu()
                                       read_lock(&kvm->mmu_lock)
                                       /* sees invalidating !=3D 0 */
                                       read_unlock(&kvm->mmu_lock)
                                       write_lock(&kvm->mmu_lock)
                                       /* sees invalidating !=3D 0 */
                                       write_unlock(&kvm->mmu_lock)
                                       return -EAGAIN
                                     /* continue: immediate retry */

Even after pvm_cached_contexts_match() sees arch->invalidating !=3D 0 under
read_lock(), kvm_pvm_vcpu_select_mmu() takes write_lock(&kvm->mmu_lock) only
to return -EAGAIN, and kvm_arch_vcpu_ioctl_run() loops immediately without
waiting or backing off.  The spinning vCPUs continuously trigger
rwlock_needbreak(&kvm->mmu_lock), forcing lock handoffs on every 1 GiB slice
and starving pvm_unmap() while burning CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D59
