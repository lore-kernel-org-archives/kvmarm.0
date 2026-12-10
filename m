Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902775;
	b=gWleRv698dk7PEZRrhB0PJc27RmdipgKFhPXKPGubyftUvBsd+H7zhazEatFIN6HSaFD
	 zWnHuBG5oUht2YU91Fe5AjdaUV61nzvWtAJLzmSGvL/XhsHVXep8Dfyp6hpeLVLgZODzf
	 XzufYk8h7nQKtJWl0yyyoVOGlEbIN3erm7jTQLLYo9gft5wXF411AolJCJwrDwPi0kJMF
	 YWU2fFQVHjGJFzhiO02WyLC7mB06P/Y0rhuUf74BR0mC/2Mqha6d4yfbXH7FmhHMx3vWH
	 rv0tjY9ZpTVcisjR+apvjOZho3aw2cUFTT5XgU1YEQVxtM2+AN6VcqmzPOXUNDqN+3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902775;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bd93Y0T4xpviYrcuK20Nx0Zc320XlDosYreCC2y4qgc=;
	b=b9MEWkb6bSutkvQ9TNL1TS6cm0Z8pQuz2G2nuBIto1ltwgIN2amipA4n4ALwUHsX0U6b
	 8lEUi2cCyUj/gh4atq6QwAUVneeGwzWh0w9yJ5n+gBmJUQ6m9yiElM1dNAuKXu2AwK+p/
	 FLNP+83ioZ6uda92VMz0hc8HTR/mCI+7/NyPr/OEnoNXhkb1z9Fp1E/sYpugtxoJn2Eyk
	 EX06w+KfbfBWEqoSv2pedjFLo1ZI4CXDkcCrGenuO5anzJKMKKaKn/EfeTn13O/TuzTq3
	 V5xz+J96jQ8IFEZsEDKg0ix9ku2ktLmVHuvq2KWvxT9PsFAvo3eSxPpBUQd1fwHDnrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT40rhFi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FBD606A31A;
	Thu, 10 Dec 2026 11:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT40rhFi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02FE51F0092B;
	Thu, 10 Dec 2026 11:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902775;
	bh=Bd93Y0T4xpviYrcuK20Nx0Zc320XlDosYreCC2y4qgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AT40rhFiNqNKsqO/dy3wXRsparJz7+Lfdo/VzJEQdjwOyAQZB15eFbbS6SIZzzOHv
	 EocfWvH0ZDptqb4AP9shZz5D7/TtlYN1Hg9ImXF5kSol4g6iwLyRxgQ9DL+2Ubujn0
	 vcWeaeLQ4FMQBABCy6NIHDrmdZUunyhlJezwLG1ez6KMipl3BYglA7cfiwcBLgAVB1
	 ovrTzt+lWfzGP4nQk+jZlfCRi7dl/rb5fsyf6OaJscfhPKYPxX8pgJl0HzHOVigKyi
	 oHXPO0jA4Bu1cYzZJqX9QLoUfAoZtqtakkEfGvJQ0gugyjbEYYhyPMre3Osg23PeOg
	 3+PekRu5VbrFQ==
Message-ID: <sashiko-outbox-260928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261210110722.31693-11-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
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
Date: Thu, 10 Dec 2026 11:39:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] KVM: arm64: realm_map_protected() undelegates granules it did
  not delegate
- [Medium] KVM: arm64: realm_map_protected() discards
  rmi_delegate_range() error code
- [Low] KVM: arm64: realm_map_unprotected() may unmap live shared
  mappings on races
--

commit a13fe9f31ccf914fc47ae9d12aba5e81ffb38374
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Support runtime faulting of memory

This commit adds runtime stage-2 fault handling for Realm VMs, delegating
and mapping private guest_memfd pages in the protected IPA region and
mapping shared guest_memfd or userspace-backed pages in the unprotected IPA
region.  It also routes attribute mismatches to KVM_EXIT_MEMORY_FAULT and
skips host stage-2 cache flushing and unmapping for Realms.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 94ecdef07509e..de3f60844fe98 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -482,6 +482,288 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm, =
unsigned long start,
>  	}
>  }
> =20
[ ... ]
> +static int realm_map_protected(struct kvm *kvm,
> +			       unsigned long ipa,
> +			       kvm_pfn_t pfn,
> +			       unsigned long map_size,
> +			       struct kvm_mmu_memory_cache *memcache,
> +			       phys_addr_t *mapped_top)
> +{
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
Does discarding the return value of rmi_delegate_range() turn a transient
RMI_BLOCKED (or negative SRO error) into a fatal -ENXIO?

When rmi_delegate_range() fails on the first granule with RMI_BLOCKED (after
rmi_smccc_invoke() exhausts its retries) or a negative errno, delegated_phys
stays equal to phys and the granule remains undelegated.  Falling through
sets map_size to PAGE_SIZE and calls rmi_rtt_data_map() with
RMI_OP_MEM_DELEGATED on an undelegated granule, failing KVM_RUN with -ENXIO
instead of returning -EAGAIN to retry after dropping mmu_lock, as
rmi_rtt_data_map() and rmi_rtt_unprot_map() do.

[ ... ]

> +		/* An IRQ can stop the RMM before it maps the first entry. */
> +		if (out_top =3D=3D ipa) {
> +			ret =3D -EAGAIN;
> +			goto err_undelegate;
> +		}
[ ... ]
> +err_undelegate:
> +	/*
> +	 * Keep completed mappings: unmapping them would destroy their RIPAS.
> +	 * A range which cannot be undelegated remains owned by the RMM.
> +	 */
> +	phys_top =3D phys + ipa_top - ipa;
> +	if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
> +		/* Progress is unknown, so pin the whole range. */
> +		for (; phys < phys_top; phys +=3D PAGE_SIZE)
> +			get_page(phys_to_page(phys));
> +	}
> +	return ret < 0 ? ret : -ENXIO;
> +}

[Severity: High]
Can err_undelegate try to undelegate a live granule that this call did not
delegate, firing a guest-drivable WARN_ON and leaking a folio reference?

In realm_gmem_abort(), two vCPUs faulting on the same unmapped private IPA
read the same mmu_invalidate_seq and serialize on kvm_fault_lock()
(write_lock(&kvm->mmu_lock), which leaves IRQs enabled):

CPU0                              CPU1
realm_gmem_abort()                realm_gmem_abort()
  read mmu_invalidate_seq           read mmu_invalidate_seq
  kvm_gmem_get_pfn(..., &pfn)       kvm_gmem_get_pfn(..., &pfn)
  kvm_fault_lock(kvm)
    realm_map_protected()
      rmi_delegate_range()
      rmi_rtt_data_map()
  kvm_fault_unlock(kvm)
                                  kvm_fault_lock(kvm)
                                    realm_map_protected()
                                      rmi_delegate_range() fails
                                      rmi_rtt_data_map() -> out_top =3D=3D =
ipa
                                      err_undelegate:
                                        rmi_undelegate_range() <-- WARN_ON
                                        get_page()             <-- leak

Because CPU0's mapping does not increment mmu_invalidate_seq, CPU1 enters
realm_map_protected() for the already-mapped page and hits
delegated_phys =3D=3D phys.  If an IRQ stops RMM before the first entry
(out_top =3D=3D ipa), err_undelegate calls rmi_undelegate_range() on CPU0's=
 live
granule.  That fails, triggers WARN_ON, and pins the page with get_page()
with no matching put_page(), leaking the page permanently and causing
__folio_has_outstanding_references() to fail later shared-to-private
conversions with -EAGAIN.

In the recovery case noted in the comment (a granule left delegated after an
earlier err_undelegate failure), that earlier failure already pinned the
page, so a later retry either leaks that pin on success or pins it a second
time on failure.

Tracking the range actually delegated by this call (or skipping
err_undelegate when delegated_phys =3D=3D phys) avoids undelegating or pinn=
ing
granules that this invocation did not delegate.

[ ... ]

> +static int realm_map_unprotected(struct kvm *kvm,
> +				 unsigned long ipa,
> +				 kvm_pfn_t pfn,
> +				 unsigned long size,
> +				 enum kvm_pgtable_prot prot,
> +				 struct kvm_mmu_memory_cache *memcache,
> +				 phys_addr_t *mapped_top)
> +{
[ ... ]
> +		if (ret) {
> +			/* Create missing RTTs and retry */
> +			int level =3D RMI_RESULT_DATA_LEVEL(ret);
> +			int req_level =3D KVM_PGTABLE_LAST_LEVEL -
> +				RMI_ADDR_RANGE_BLOCK_SIZE(range_desc);
> +
> +			if (RMI_RESULT_STATUS(ret) =3D=3D RMI_BLOCKED)
> +				return -EAGAIN;
> +			if (RMI_RESULT_STATUS(ret) !=3D RMI_ERROR_RTT ||
> +			    ++retries > REALM_MAP_MAX_RETRIES ||
> +			    level < realm->start_level)
> +				return -ENXIO;
> +
> +			/* Replace an existing mapping to update its permissions. */
> +			if (level >=3D req_level) {
> +				realm_unmap_shared_range(kvm, ipa, ipa_top, false,
> +							 memcache);
> +				continue;
> +			}

[Severity: Low]
This rests on an RMM architecture detail that could not be confirmed from
the kernel source: does SMC_RMI_RTT_UNPROT_MAP return RMI_ERROR_RTT with
level >=3D req_level when an identical unprotected mapping already exists at
ipa, rather than succeeding idempotently?

If so, concurrent translation faults from two Realm vCPUs on the same shared
IPA will tear down a live mapping.  Neither realm_gmem_abort() nor
realm_s2_fault_map() tells realm_map_unprotected() whether the fault is a
permission fault, and installing a mapping does not bump mmu_invalidate_seq.
The second vCPU then hits level >=3D req_level and calls
realm_unmap_shared_range(), unmapping the first vCPU's live entry and
issuing stage-2 TLB invalidations only to reinstall the identical mapping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210110722.3169=
3-1-steven.price@arm.com?part=3D10
