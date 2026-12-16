Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439522;
	b=s2+gaUho0qkvklOl8G+fqd72yv49pL2dZmN5zGCsrnRcM8i0nOCrojLPES3xjT8K4wv/
	 VY2NQ6aQVx/2/skecMTNul6ZTB+hUgj5bLz6fMJgI/GvhOobJ17JfsA1qciCtgNTzdCGf
	 8gQhIq+7m/QipJk0ynvkau8GqHl/Jq36YcXAu2CUt256lriOy2vFByFS67gOZTYRQW9x/
	 mqXd51AsoxQa3yHlat7/n4SL+Cro3n0g73WrWmAipCFt2VP5g1TGVNKDxkYu5Cz+A0F8C
	 Igz3Hf6EVcsghTqka6zyAZWc+tX+qGnY76cJ4xxB8k0tGq6uhLYB/m3n/1YDxCtTvUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=upBAL7lKcmPN5KR4/A9BqqDcF2/03bZxGBLUJ+5o7Ds=;
	b=dARws4rU1lSnjZXO2YP/c4Km/dC5QV4K+4WNJHMkUMdpHc6ZK5NPpeBhVZIhf5txxa78
	 9SzC4gdS8mrG7N7MInIYe5rdM1GpbHO1iqcvlgPbHaNmT88JbddoifOuih9rlQaN30sUi
	 qLXXuxd1qwFJJkcP43DRtKO+0zp6IpiL/MJWTmzLfHI8IhEnBaWu5gBnvgG1qyjSUlTPL
	 MxphIyiGH/5lsYtaAcYqubryizl4QQeVJeCW4Ec4wq6oNPH/4PxtMIsP9MgUqa4tDfhQT
	 Ri6mfkkV8PFCD48An+BdVlUHZIyOW+8ZEY1CyImU/CfzIN8A9eicYrT04gRkfYH4xTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEvthGw3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EB4606A324;
	Wed, 16 Dec 2026 16:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEvthGw3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FAAB1F01562;
	Wed, 16 Dec 2026 16:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439522;
	bh=upBAL7lKcmPN5KR4/A9BqqDcF2/03bZxGBLUJ+5o7Ds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jEvthGw3PdVdIyuBmmLAhNOgSolVEFKPNpiN73U9WkjFjzf7htbgmsZOV5iPHbOfY
	 QasGBeJcIpi69hHfvA37dn0nrPBybuvbJ+5ctKGj/tudge8L6vHpP6frKLeNKT1QId
	 H7UqxIHODOpNNw/O2snlpL12qmXyBZfQ8FfdOuCcryqCsRJSsPexNEDFQrgzGVUx9G
	 O4oRJmQ0r/ga8FBnMCb9Nx1iIzyfFvsvMYtkfHbmAzS8k1K7iHdjMRG55HGL+QBmtv
	 mrWc3nMmbx7FssG8A1hY5c8iJ3g/so9xQuf3+4oYzyDQ/o0Ol7H2YGr+QmIGMRaUyA
	 G/TBJ/fcTjqkg==
Message-ID: <sashiko-outbox-273515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/12] KVM: arm64: CCA: Support runtime faulting of
 memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261216161749.161009-12-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-12-steven.price@arm.com>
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
Date: Wed, 16 Dec 2026 16:45:21 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] KVM: arm64: realm_map_protected() discards
  rmi_delegate_range() error code
- [Medium] KVM: arm64: realm_map_unprotected() ignores
  realm_unmap_shared_range() failures
- [Medium] KVM: arm64: realm_create_rtt_levels() turns RMI_BLOCKED into
  WARN + fatal error
- [Low] KVM: arm64: does realm_gmem_abort() miss exclusive/atomic fault
  handling?
- [Low] KVM: arm64: can private perm faults hit VM_WARN_ON_ONCE in
  realm_gmem_abort()?
- [Low] KVM: arm64: realm_map_unprotected() may unmap live shared
  mappings on races
--

commit 48a2373de69488995d7b81011d0018c024accaf2
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Support runtime faulting of memory

This commit adds runtime stage-2 fault handling for Realm VMs, delegating
and mapping private guest_memfd pages via the RMM and mapping shared pages
as unprotected memory.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 655e021ed8516..997d4001ca841 100644
> --- a/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -1889,6 +1897,64 @@ static int gmem_abort(const struct kvm_s2_fault_de=
sc *s2fd,
>  	return ret;
>  }
> =20
> +static int realm_gmem_abort(const struct kvm_s2_fault_desc *s2fd)
> +{

[ ... ]

> +	gfn =3D kvm_gfn_from_fault(kvm, s2fd->fault_ipa);
> +	is_private =3D kvm_realm_is_private_address(&kvm->arch.realm,
> +						  s2fd->fault_ipa);
> +	VM_WARN_ON_ONCE(write_fault && exec_fault);
> +	VM_WARN_ON_ONCE(is_private && kvm_s2_fault_is_perm(s2fd));

[Severity: Low]
Can the RMM ever deliver a stage-2 permission fault (ESR_ELx_FSC_PERM) to
the host for a protected IPA, for example with RMI S2AP permission controls?
This rests on an RMM architectural detail that this review could not confir=
m.

If the RMM can report such a fault, a Realm guest can trigger this
VM_WARN_ON_ONCE() (panicking a host with CONFIG_DEBUG_VM and
panic_on_warn=3D1), and execution then falls through to realm_map_protected=
()
on the already-mapped page.

[ ... ]

> +	kvm_fault_lock(kvm);
> +	if (mmu_invalidate_retry(kvm, mmu_seq)) {
> +		ret =3D -EAGAIN;
> +	} else {
> +		ret =3D realm_map_ipa(kvm, s2fd->fault_ipa, pfn, PAGE_SIZE,
> +				    prot, memcache, &mapped_top);
> +		if (mapped_top > s2fd->fault_ipa)
> +			ret =3D 0;
> +	}
> +	kvm_fault_unlock(kvm);

[Severity: Low]
Does the RMM forward a stage-2 unsupported exclusive or atomic access fault
(ESR_ELx_FSC_EXCL_ATOMIC) to the host in rec_exit.esr rather than handling
it internally?  This rests on an RMM architectural detail that this review
could not confirm.

kvm_handle_guest_abort() lets esr_fsc_is_excl_atomic_fault() reach
vm_mem_abort().  Unlike user_mem_abort() -> kvm_s2_fault_compute_prot(),
which calls kvm_inject_dabt_excl_atomic(), realm_gmem_abort() falls through
to realm_map_ipa() on an already-mapped page.

If reachable, a shared guest_memfd fault would unmap and remap the page in
an infinite loop under write_lock(&kvm->mmu_lock), while a private fault
would fail with -ENXIO or loop.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index dd518aed5cd06..42fef721d3a9f 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -480,6 +480,291 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm, =
unsigned long start,
>  	}
>  }
> =20

[ ... ]

> +	if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
> +		if (delegated_phys =3D=3D phys) {
> +			/*
> +			 * Another vCPU likely raced to delegate and map the page, but
> +			 * it may also be delegated without a mapping after an error.
> +			 * Try to map the page rather than assume it is already mapped.
> +			 */
> +			map_size =3D PAGE_SIZE;
> +		} else {
> +			/* Partial delegation - map as much as we can */
> +			map_size =3D delegated_phys - phys;
> +		}
> +	}

[Severity: Medium]
Should realm_map_protected() inspect the return value of
rmi_delegate_range() when delegated_phys =3D=3D phys?

rmi_delegate_range() can fail on the first granule with transient
RMI_BLOCKED (after rmi_smccc_invoke() exhausts its retries) or a negative
error such as -ECANCELED, leaving the granule undelegated.

Discarding the error proceeds to rmi_rtt_data_map() on an undelegated
granule and fails KVM_RUN with -ENXIO, instead of returning -EAGAIN so
realm_gmem_abort() can drop mmu_lock and retry (or propagating the negative
error).

[ ... ]

> +			ret =3D realm_create_rtt_levels(realm, ipa, level,
> +						      req_level,
> +						      memcache);
> +			if (ret)
> +				goto err_undelegate;

[Severity: Medium]
Can transient RMI_BLOCKED during RTT creation here (and in
realm_map_unprotected()) fail KVM_RUN instead of retrying?

In realm_create_rtt_levels(), RMI_BLOCKED from rmi_rtt_create() triggers
WARN(1) and returns -ENXIO, and RMI_BLOCKED from rmi_delegate_page() in
alloc_delegated_granule() returns PHYS_ADDR_MAX, which becomes -ENOMEM.

Because realm_gmem_abort() and realm_s2_fault_map() only retry on -EAGAIN,
propagating -ENXIO or -ENOMEM aborts KVM_RUN instead of dropping mmu_lock
and retrying.

[ ... ]

> +			/* Replace an existing mapping to update its permissions. */
> +			if (level >=3D req_level) {
> +				realm_unmap_shared_range(kvm, ipa, ipa_top, false,
> +							 memcache);
> +				continue;
> +			}

[Severity: Medium]
What happens here if realm_unmap_shared_range() fails on RMI_BLOCKED or a
negative SRO error?

realm_unmap_shared_range() returns void, fires WARN_ON, and exits without
unmapping the conflicting entry.  realm_map_unprotected() then retries
rmi_rtt_unprot_map() until retries exceed REALM_MAP_MAX_RETRIES, firing
WARN_ON each time and failing KVM_RUN with -ENXIO instead of -EAGAIN.

[Severity: Low]
Does SMC_RMI_RTT_UNPROT_MAP return RMI_ERROR_RTT with level >=3D req_level
when an identical unprotected mapping already exists at ipa, rather than
succeeding idempotently?  This rests on an RMM architectural detail that
this review could not confirm.

Neither realm_gmem_abort() nor realm_s2_fault_map() tells
realm_map_unprotected() whether the fault is a permission fault or a
translation fault, and installing a mapping does not bump
kvm->mmu_invalidate_seq.

If the RMM returns RMI_ERROR_RTT on an existing identical mapping, two
vCPUs racing on a translation fault for the same shared IPA will cause the
second vCPU to unmap the live shared mapping under write_lock(&kvm->mmu_loc=
k)
and invalidate stage-2 TLBs only to reinstall the identical entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216161749.1610=
09-1-steven.price@arm.com?part=3D11
