Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903133;
	b=pARbtDJbx2lStRdTZZJlc5C427QdaPfnXH3/Rq8w5I4sbMq264BLHg+av6pkmIVevEv7
	 OfUM0Z+9Rtk+Y/GoP+MAgG5UDqCKNwlW+s6hZKdPD3GBWM/8788S7XJnjlHLY7k0Y0UhV
	 fMjrVEmMk9ZotkEcqquMgcjHBVoxY0G1A0yNtMHVV8MrND711lZWzS37ckVBma7Yd1Uhg
	 ncKhAtw4yWzDvqCli5k8rfQZiLKNB+iu+3WL0zQNEmdbckCmKZE7Yt7BMW9Qie4zw0RHA
	 mE7TQhHI7J4uci4OxMR4A5dWbmbbFpbnqQpk0NQDAAYqaFUNFm5EiQ1AGgUo9tNpWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ChnhzOfLtZIhmymCSAafF3Zu8PjQkudi0Aaqc9P5csM=;
	b=Qgvras7AfOzqR6E64BQBcmeoDIe/ojMGQcE5eXJxgwyhzryqtxn7nUFQcLwbArDV+JmU
	 VpEWm3jODr5J/tyPGreeb0F/vW6sGBrrxJyctl2/qWqTJM1jk6sis3aHeImrq3q34t6KQ
	 GwsuPB0lWJkxeNzbEyfIHjdOQeQaMzo2ZG9532/uK+wtogjNhbwEOTQy3pfI1Onb5aALq
	 1HK6PoO3Q1uH3r72jLfoAAjlm3qxHs12aCDuCqdEK0CutCtVjvWcARsWyWvz14IOR3ze2
	 nOtcPsoWYXqHdOE5CRWWkV5r8LjbITONFgDCyljLR3oe3I3MauZ0TdGGWAetiL/181Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVv6Swul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E28606A31D;
	Thu, 10 Dec 2026 11:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVv6Swul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D0101F0092B;
	Thu, 10 Dec 2026 11:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903133;
	bh=ChnhzOfLtZIhmymCSAafF3Zu8PjQkudi0Aaqc9P5csM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gVv6Swultah4JZAU2rABXbkVePaI608uJ4UUijWHaTuD/P/kDXo0ZBJcwtM2WsMGz
	 Wxc3bMr44bu3/4X1v3zOPJwYveJ3fzz+wqwoGjoC/1kb8ShA2Tp+gu9hSgpBhNu9Kz
	 GrwPd1h0c4U444eDXG1VLWAI9fBt9B1mEMMlKPxU6F/XI4ebVbcYbnrgXAL7auMGf/
	 PZ9y0dFgV8J+pOTGv+BZKJyAsttFjFF8xVWU8CFLxM4nF860vzaZ2L7U5vZOPuA7i4
	 WUGyxrA42iyo98JNuQDsW7QD7bKZXfr/vhNBd4xuDg04uczqc2gjHVd6q5cx4N997X
	 rxbWw1cSK2CXw==
Message-ID: <sashiko-outbox-260938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261210110722.31693-12-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-12-steven.price@arm.com>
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
Date: Thu, 10 Dec 2026 11:45:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: realm_map_protected() concurrent fault race leaks
  page ref
- [Medium] KVM: arm64: realm_unmap_private_range() skips get_page() on
  undelegate error
--

commit 6497ff20a6340b9e03e2d4cc381d914be28d90be
Author: Suzuki K Poulose <suzuki.poulose@arm.com>

KVM: arm64: CCA: Add Realm stage-2 MMU operations

This commit wires up the Realm stage-2 MMU callbacks in realm_vm_s2_ops
and registers them for VM_REALM, routing stage-2 faults, unmaps, and
destruction through the Realm helpers.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 14ffbbaecad4c..2659dfaaf1393 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -353,6 +366,15 @@ static void no_stage2_unmap_range(struct kvm_s2_mmu =
*mmu,
>  {
>  }
> =20
> +static void realm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
> +				     phys_addr_t start, u64 size, bool may_block,
> +				     enum kvm_gfn_range_filter filter)
> +{
> +	struct kvm *kvm =3D kvm_s2_mmu_to_kvm(mmu);
> +
> +	kvm_realm_unmap_range_filter(kvm, start, size, may_block, filter);
> +}

[Severity: Medium]
Can realm_stage2_unmap_range() return still-delegated pages to the host
allocator when undelegation fails?

arch/arm64/kvm/rmi.c:realm_unmap_private_range() {
	...
	switch (RMI_RESULT_STATUS(ret)) {
	case RMI_SUCCESS:
		ret =3D undelegate_range_desc(out_range);
		WARN_ON(ret);
		break;
	...
}

Unlike realm_map_protected(), this only warns on a failed undelegation
instead of pinning the affected range with get_page().  Because
realm_stage2_unmap_range() returns void, callers such as
kvm_gmem_punch_hole() immediately proceed to
truncate_inode_pages_range() and free pages that remain owned by the
RMM, risking a host crash when normal-world code later accesses them.

[ ... ]

> @@ -3359,6 +3396,16 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s=
2_ops =3D {
>  	.vm_mem_abort			=3D kvm_vm_mem_abort,
>  };
> =20
> +static const struct kvm_vm_s2_ops realm_vm_s2_ops =3D {
> +	.vm_stage2_destroy		=3D realm_stage2_destroy,
> +	.vm_flush_remote_tlbs		=3D realm_flush_remote_tlbs,
> +	.vm_flush_remote_tlbs_range	=3D realm_flush_remote_tlbs_range,
> +	.vm_age_gfn			=3D no_age_gfn,
> +	.vm_test_age_gfn		=3D no_age_gfn,
> +	.vm_stage2_unmap_range		=3D realm_stage2_unmap_range,
> +	.vm_mem_abort			=3D realm_mem_abort,
> +};

[Severity: High]
Can a concurrent private stage-2 fault across two vCPUs leak a
guest_memfd page reference and abort KVM_RUN with -ENXIO?

vCPU0                             vCPU1
realm_gmem_abort()                realm_gmem_abort()
  kvm_gmem_get_pfn() -> phys        kvm_gmem_get_pfn() -> phys
  kvm_fault_lock(kvm)
  realm_map_protected()
    rmi_delegate_range(phys)
    rmi_rtt_data_map(ipa, phys)
  kvm_fault_unlock(kvm)
                                    kvm_fault_lock(kvm)
                                    realm_map_protected()
                                      rmi_delegate_range(phys) -> fails
                                      rmi_rtt_data_map() -> -ENXIO
                                      err_undelegate:
                                        rmi_undelegate_range(phys)
                                          <-- fails, WARN_ON + get_page()

Mapping a page does not increment mmu_invalidate_seq, so vCPU1 passes
mmu_invalidate_retry() and calls arch/arm64/kvm/rmi.c:realm_map_protected()
for the same ipa and phys.  When rmi_delegate_range() fails with
delegated_phys =3D=3D phys, realm_map_protected() sets map_size =3D PAGE_SI=
ZE
without recording that it delegated nothing.  rmi_rtt_data_map() then
fails on the already-mapped entry and jumps to err_undelegate, where
rmi_undelegate_range() fails on vCPU0's live granule, triggering a
guest-drivable WARN_ON(), permanently pinning the page with get_page(),
and returning -ENXIO.

Separately, discarding the return value of rmi_delegate_range() means
that an RMI_BLOCKED failure with delegated_phys =3D=3D phys proceeds to
rmi_rtt_data_map() with RMI_OP_MEM_DELEGATED on an undelegated page
instead of returning -EAGAIN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210110722.3169=
3-1-steven.price@arm.com?part=3D11
