Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000293;
	b=exlszsNi0SB/d/tO7OyPLITIxscDP1YAxDdPZ8IqC8No4PSMFmU39V12RzcPI23eRLod
	 NJG6hm7SaR/c50rSqTzwXPMqU/SPkKp/HzVj6cIgQ0nx1s1IfkjOHOhfQGhxp2VsUIBNb
	 QFUM71DRFHuyvJ5C5c5V8OLJKMyGQODtrihRWumuWVb6XE6Zv8UK63VMxDj/rzQDBqrWs
	 /TYQK/Jyn6RNKoVnMOmlsTraRZt/vL0NrHfUl9tTglaGKRLWwP/Dkdv7c/cqkbFPdevHk
	 S8FuI2aUhlI1+TbDsusFbDxP+dV55nT9nPjPn+TWwKhCeuTCF/W2inwm3K0rwHS9B+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SBHpmz0pbtznE1QDWJRYSI46LDZ5SwqHI7s+Zyx/r0U=;
	b=S7/7BCSMmawF0JB7QgT0IBgJbAm9Vl9RzXvEZhdVHdbDQOv9FKUaCEqjJzPXXCoWwh7S
	 ejXjtfnms/WM9ejwkw35u9VG3gwjsRJATbOcE60mAiW/D4iSuo7xszWGNIBduEqiDh8DJ
	 z5u9Y6v/eRGLE+ExMdBx7vAtKinIPhSYDZ9+RqvwUUMOGA1SQEdcuoRQjAfClGXUUpeFC
	 OvRfnDqYnSy5lqTdkjJ8iyLNPDKqMRnxSsMwTdhxpc1lhD3IfIB5QCQEae8XWdy+aHDmT
	 wyE7KbqPfBweGF9LR94aw13ZZuqL4rGbjykMgZTIZPsNUml8cffmTzS2wEYP+Km4h+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU0z7PTZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A39F606A31A;
	Wed, 23 Dec 2026 04:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU0z7PTZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAF1F1F000D9;
	Wed, 23 Dec 2026 04:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000293;
	bh=SBHpmz0pbtznE1QDWJRYSI46LDZ5SwqHI7s+Zyx/r0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LU0z7PTZmxVDZtd7BsPL+i5nEiwLjIQv46RDJzQ4EA+2B+9Y3abggOKErAb9M6g79
	 fKQRZJqVcqsB2VbwrylnXCuSEgz484H2rsJJG4+Ej4ilgxJIhcx5GvSfFunFgB+ebg
	 9iL/gUDdYoYXoonNXk2Odctw8gCvmkRmJd4wz5nwYj7iy27rbYAxJdNHJubfr0SGq2
	 KTv4qfAN5hVqL8jvtDKMcXbB8KgPGipL+IpgaKNap9vV2f+vadG+US8xBqVNuhrQWu
	 2O3Zeu9cnC9ZXwHmkIaLNZVXcFpRYu+52QDCw3EL6B3t9Z0+Lb4XH7WsQDZNseicWV
	 ChKUmDNL9hSBw==
Message-ID: <sashiko-outbox-285496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 51/86] KVM: arm64: pvm: Walk guest stage-1 tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-52-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-52-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:31:32 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] KVM: arm64: pvm_s1_setup_walk() faults IPS=3D=3D7 before EPD/E0PD
  and VA checks
- [Medium] KVM: arm64: inconsistent OA-size and AF fault order in
  pvm_s1_walk()
- [Medium] KVM: arm64: pvm: unsupported MAIR/shareability turned into
  permission fault
- [Medium] KVM: arm64: pvm: VM-wide gfn_to_memslot() thrashes
  last_used_slot on walks
- [Low] KVM: arm64: pvm: duplicate ESR/PTE macros and dead wi->hpd check
  in walk.c
- [Low] KVM: arm64: pvm: architectural question on implicit PXN vs
  APTable ordering
- [Low] KVM: arm64: pvm: TCR_E0PD0/E0PD1 enforced without FEAT_E0PD VM
  feature check
- [Low] KVM: arm64: pvm: undocumented kvm->srcu and sleepable-context
  contract
- [Low] KVM: arm64: pvm: architectural question on non-canonical
  VA[63:56] fault code
- [Low] KVM: arm64: verify SCTLR_EL1.WXN effect on UX in
  pvm_s1_compute_permissions()
--

commit 59a3c73f470e1a8cc357e7abc3d6fce8e7377e73
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Walk guest stage-1 tables

This commit adds a guest stage-1 page-table walker for PVM mode that reads
guest descriptors through KVM memory slots and computes the translated IPA,
effective permissions, or guest abort syndrome.

> diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
> index 519c852203c63..4d42a1524cb6a 100644
> --- a/arch/arm64/kvm/pvm/mmu.h
> +++ b/arch/arm64/kvm/pvm/mmu.h

[ ... ]

> @@ -48,6 +104,9 @@ void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block=
);
>  int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
>  void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu);
>  bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu);
> +int kvm_pvm_read_guest_page(struct kvm *kvm, u64 ipa, void *data, size_t=
 len);
> +int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u64 va,
> +			   struct kvm_s1_trans *result);
>  u64 kvm_pvm_shadow_s1_addr(u64 va);

[Severity: Low]
Should these new cross-file helpers document or assert their locking and
context requirements?

kvm_pvm_read_guest_page() (and kvm_pvm_walk_shadow_s1() through it) calls
gfn_to_memslot(), which requires kvm->srcu or kvm->slots_lock, and
copy_from_user(), which requires sleepable context with current->mm matching
kvm->mm and no spinlocks such as kvm->mmu_lock held.

> diff --git a/arch/arm64/kvm/pvm/walk.c b/arch/arm64/kvm/pvm/walk.c
> new file mode 100644
> index 0000000000000..c9779394b3ebb
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/walk.c

[ ... ]

> +#define PVM_S1_DESC_TYPE	BIT(1)
> +#define PVM_S1_DESC_BLOCK	0
> +#define PVM_S1_FSC_ADDRSZ	0
> +#define PVM_S1_TABLE_AP		GENMASK_ULL(62, 61)
> +
> +struct pvm_s1_walk_info {
> +	u64 baddr;
> +	u64 va;
> +	unsigned int max_oa_bits;
> +	unsigned int txsz;
> +	int start_level;
> +	bool ttbr1;
> +	bool walk_disabled;
> +	bool hpd;
> +};
> +
> +static u32 pvm_s1_fsc(int level, u32 type)
> +{
> +	return type | (level & ESR_ELx_FSC_LEVEL);
> +}

[Severity: Low]
Can this reuse the existing ESR and page-table definitions from asm/esr.h
and asm/pgtable-hwdef.h instead of redefining them here?

PVM_S1_FSC_ADDRSZ, PVM_S1_TABLE_AP, and pvm_s1_fsc() duplicate
ESR_ELx_FSC_ADDRSZ, S1_TABLE_AP, and the ESR_ELx_FSC_*_L() helpers.

Also, wi->hpd and its check in pvm_s1_walk() appear to be dead code because
set_tcr() in arch/arm64/kvm/sys_regs.c always clears TCR_EL1_HPD0 and
TCR_EL1_HPD1 in PVM mode, as the commit message notes.

[ ... ]

> +	if (tcr & (wi->ttbr1 ? TCR_TBI1 : TCR_TBI0)) {
> +		if (wi->ttbr1)
> +			va |=3D GENMASK_ULL(63, 56);
> +		else
> +			va &=3D GENMASK_ULL(55, 0);
> +	}
> +	wi->va =3D va;

[Severity: Low]
This question rests on an ARM64 architectural detail that could not be
confirmed from the kernel source or loaded documentation: when TBI0 (for
VA[55] =3D=3D 0) or TBI1 (for VA[55] =3D=3D 1) is clear and VA[63:56] does =
not match
the sign-extension of VA[55], does the architecture require a level-0 Addre=
ss
Size Fault rather than a level-0 Translation Fault?

If so, leaving VA[63:56] intact here causes pvm_s1_check_input_size() in
pvm_s1_walk() to report a level-0 Translation Fault instead of a level-0
Address Size Fault.  For comparison, setup_s1_walk() in arch/arm64/kvm/at.c
reports an Address Size Fault when !tbi and sign_extend64(va, 55) !=3D va.

[ ... ]

> +	if (!vcpu_mode_priv(vcpu) &&
> +	    (tcr & (wi->ttbr1 ? TCR_E0PD1 : TCR_E0PD0)))
> +		wi->walk_disabled =3D true;

[Severity: Low]
Should E0PD enforcement be gated on
kvm_has_feat(vcpu->kvm, ID_AA64MMFR2_EL1, E0PD, IMP)?

ID_AA64MMFR2_EL1.E0PD is writable from userspace via KVM_SET_ONE_REG, and
set_tcr() does not mask TCR_EL1_E0PD0 or TCR_EL1_E0PD1.  If userspace hides
FEAT_E0PD from the VM, this still injects level-0 translation faults for
guest EL0 when those bits are set, unlike setup_s1_walk() in
arch/arm64/kvm/at.c.

> +
> +	ret =3D pvm_s1_setup_geometry(tcr, wi);
> +	if (ret)
> +		return ret;
> +
> +	ips =3D FIELD_GET(TCR_IPS_MASK, tcr);
> +	if (ips >=3D ARRAY_SIZE(oa_bits))
> +		return -ERANGE;

[Severity: Medium]
Does returning -ERANGE here report a level-0 Address Size Fault before
EPD/E0PD and VA range checks are evaluated?

pvm_s1_setup_walk() records wi->walk_disabled without returning, and
pvm_s1_check_input_size() only runs later in pvm_s1_walk().  When a guest
programs TCR_EL1.IPS to 0b111, kvm_pvm_walk_shadow_s1() converts -ERANGE
into a level-0 Address Size Fault and returns before pvm_s1_walk() runs, so
disabled walks and out-of-range VAs get the wrong syndrome instead of the
level-0 Translation Fault described in the commit message.

Separately, as an architectural detail that could not be confirmed from the
kernel source or loaded documentation: should reserved IPS =3D=3D 0b111 fau=
lt
unconditionally, or be clamped to the maximum supported PA size (48 bits) as
ps_to_output_size() in arch/arm64/include/asm/kvm_nested.h does?  If it
should clamp, this also injects spurious Address Size Faults on valid guest
translations.

[ ... ]

> +int kvm_pvm_read_guest_page(struct kvm *kvm, u64 ipa, void *data, size_t=
 len)
> +{
> +	struct kvm_memory_slot *slot;
> +	gfn_t gfn =3D ipa >> PAGE_SHIFT;
> +	unsigned long hva;
> +
> +	slot =3D gfn_to_memslot(kvm, gfn);
> +	if (slot && (slot->flags & KVM_MEMSLOT_INVALID))
> +		return -EAGAIN;
> +
> +	hva =3D gfn_to_hva_memslot_prot(slot, gfn, NULL);
> +	if (kvm_is_error_hva(hva) || len > PAGE_SIZE - offset_in_page(ipa))
> +		return -EFAULT;
> +
> +	return copy_from_user(data, (void __user *)(hva + offset_in_page(ipa)),
> +			      len) ? -EFAULT : 0;
> +}
> +
> +static int pvm_s1_read_desc(struct kvm_vcpu *vcpu, u64 ipa, u64 *desc)
> +{
> +	__le64 val;
> +	int ret;
> +
> +	/* Aligned descriptors cannot straddle a host page. */
> +	ret =3D kvm_pvm_read_guest_page(vcpu->kvm, ipa, &val, sizeof(val));

[Severity: Medium]
Can pvm_s1_read_desc() use kvm_vcpu_gfn_to_memslot(vcpu, gfn) instead of the
VM-wide gfn_to_memslot()?

gfn_to_memslot() updates the shared slots->last_used_slot on every miss,
dirtying the first cacheline of struct kvm_memslots.  Because
pvm_s1_read_desc() runs at every walk level on shadow faults, multi-vCPU
guests with multiple RAM memslots will bounce that cacheline across CPUs ev=
en
though vcpu is already available here.

[ ... ]

> +	if (result->ap_table & BIT(0)) {
> +		result->ur =3D false;
> +		result->uw =3D false;
> +	}
> +	if (result->ap_table & BIT(1)) {
> +		result->pw =3D false;
> +		result->uw =3D false;
> +	}
> +	if (result->pxn_table)
> +		result->px =3D false;
> +	if (result->uxn_table)
> +		result->ux =3D false;
> +
> +	/* EL0-writable memory is implicitly execute-never at EL1. */
> +	if (result->uw)
> +		result->px =3D false;

[Severity: Low]
This question rests on an ARM64 architectural detail that could not be
confirmed from the kernel source or loaded documentation: when a leaf
descriptor grants EL0 write permission (AP[2:1] =3D=3D 0b01) with PXN =3D=
=3D 0 under
a table descriptor with APTable[0] or APTable[1] set, does implicit EL1
execute-never apply to the leaf AP bits before APTable restrictions, or only
to the effective uw permission after APTable is applied?

If it applies before APTable (as compute_s1_direct_permissions() in
arch/arm64/kvm/at.c does), clearing result->uw via APTable first leaves
result->px true here and would allow guest EL1 execution where hardware
raises a permission fault.

> +
> +	/*
> +	 * Deny a leaf whose attribute the host's fixed MAIR cannot
> +	 * represent.  The consumer then reports a permission fault
> +	 * instead of mapping the page with attributes the guest did not
> +	 * ask for.
> +	 */
> +	type =3D pvm_s1_attr_type(ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1),
> +				result->desc);
> +	if (type =3D=3D PVM_S1_ATTR_UNSUPPORTED) {
> +		result->pr =3D false;
> +		result->pw =3D false;
> +		result->ur =3D false;
> +		result->uw =3D false;
> +		result->px =3D false;
> +		result->ux =3D false;
> +		return;
> +	}

[Severity: Medium]
Should an unsupported guest MAIR or shareability encoding be surfaced as a
fabricated guest stage-1 Permission Fault?

When a guest maps Normal memory with a valid encoding outside 0x44/0xff (for
example Write-Through 0xbb from ioremap_wt()) or without Inner Shareable,
clearing all permission bits while returning 0 causes callers to inject a
Permission Fault for a valid writable PTE.  A guest fault handler inspecting
its own page table will see valid permissions and can spin in a fault loop
rather than exiting cleanly to userspace with an error like -EOPNOTSUPP.

The commit message also only says that 0x44/0xff Inner Shareable Normal
mappings are accepted, without mentioning that other valid attributes are
turned into guest Permission Faults.

[ ... ]

> +	sctlr =3D ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
> +	if (sctlr & SCTLR_ELx_WXN) {
> +		if (result->pw && result->px)
> +			result->px =3D false;
> +		if (result->uw && result->ux)
> +			result->ux =3D false;
> +	}

[Severity: Low]
This question rests on an ARM64 architectural detail that could not be
confirmed from the kernel source or loaded documentation: when SCTLR_EL1.WXN
is set, does WXN revoke unprivileged execute permission (ux) only for pages
writable at EL0 (uw =3D=3D true), or for any page writable at any privilege
level, including EL1-only writable pages (AP[2:1] =3D=3D 0b00, where pw =3D=
=3D true
and uw =3D=3D false)?

If EL1-writable pages must also be execute-never at EL0, this check clears
result->px while leaving result->ux true when PTE_UXN is clear, keeping
execute permission enabled on that page.

[ ... ]

> +		if (FIELD_GET(PVM_S1_DESC_TYPE, desc) =3D=3D PVM_S1_DESC_BLOCK) {
> +			if (level =3D=3D 1 || level =3D=3D 2)
> +				break;
> +
> +			result->esr =3D pvm_s1_fsc(level, ESR_ELx_FSC_FAULT);
> +			result->desc =3D desc;
> +			return 1;
> +		}
> +
> +		if (pvm_s1_check_output_size(wi, desc)) {
> +			result->esr =3D pvm_s1_fsc(level, PVM_S1_FSC_ADDRSZ);
> +			result->desc =3D desc;
> +			return 1;
> +		}
> +
> +		if (level =3D=3D 3)
> +			break;
> +
> +		if (!wi->hpd) {
> +			result->ap_table |=3D FIELD_GET(PVM_S1_TABLE_AP, desc);
> +			result->uxn_table |=3D desc & PMD_TABLE_UXN;
> +			result->pxn_table |=3D desc & PMD_TABLE_PXN;
> +		}
> +		baddr =3D desc & GENMASK_ULL(47, PAGE_SHIFT);
> +		va_top =3D va_bottom - 1;
> +		level++;
> +	}
> +
> +	if (!(desc & PTE_AF)) {
> +		result->esr =3D pvm_s1_fsc(level, ESR_ELx_FSC_ACCESS);
> +		result->desc =3D desc;
> +		return 1;
> +	}
> +
> +	output =3D (desc & GENMASK_ULL(47, va_bottom)) |
> +		 (va & GENMASK_ULL(va_bottom - 1, 0));
> +	if (pvm_s1_check_output_size(wi, output)) {
> +		result->esr =3D pvm_s1_fsc(level, PVM_S1_FSC_ADDRSZ);
> +		result->desc =3D desc;
> +		return 1;
> +	}

[Severity: Medium]
Why do block leaves and level-3 page leaves check output address size and
PTE_AF in opposite orders?

Level-1 and level-2 block descriptors break out before the loop's
pvm_s1_check_output_size() call, so an unaccessed block with an out-of-range
output address reports an Access Flag Fault.  A level-3 page hits
pvm_s1_check_output_size() inside the loop before breaking out, so it repor=
ts
an Address Size Fault instead (and then runs pvm_s1_check_output_size() a
second time after the loop).

Breaking on level =3D=3D 3 before the table output-size check and running
pvm_s1_check_output_size() before the PTE_AF check (as walk_s1() in
arch/arm64/kvm/at.c does) would make both leaf paths consistent and remove
the duplicate check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D51
