Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050392;
	b=g0x7rsgqiD8WmTDScBZ3s945U8AjuZRKGV04eXiDtKZb6MB/Q65Jg7Cioxy0klRX/U4z
	 3AxB7OgOn3+y5JVlA3defEvFa46Ynus6W/7ZF+sRuAAz6BkpWB93Jf4tA070waTK89Jha
	 r/qM5skAw+C1yYEbGIQbA4wV569RUe1A/GWoj/NQJWTxtHDM7oxc8dQEp1TnQfncnHqXw
	 dfyd/P+1Py1dSSL0SkRJ4RV1bPpWdO6PlCyNuWf964ErWkG6utBMAVlDVemA/JCE59YYN
	 xiGykhy35VjfVM7FjTFoMcPuukAszt6OXUUaIyvZlxkDuF7kRmqAEuq0b+L0AyQVPvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iDdJEh5aIKPCWRJ9gFxdfnheRYGq8yyMlGemYnDVj0o=;
	b=k+ycz/74taIfVklvptUdKOwUBSaqEPgPxd+CfWxfUxvrRwVBViLm5Rtf+18iHicfkFx5
	 EamV3+3O/5lDmEeei1MRWnbbdBJSy5oAGoozC24sHZWAjuRsir8DRiuC7klYx5JP567bP
	 iSBYUjRo1QhyAeyYF7vwdluqmc3+lqtaGNEDkfEbBOGL8ypeqcYootg0loGO0U92sb+nC
	 wx5R0usU8nBBIUPqfi070IBoHeInUfa9anWz5Xf4AqVws9htIyNWyTb3P/R5a+zTEWKd0
	 p/fJgRARmnDyCf0/aEeKKyK2/uk1qKYoeOahxMXD7kaQd5U6fLXqj+SOc7GwN7GN7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvysSoyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCD2606A320;
	Mon, 30 Nov 2026 14:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvysSoyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0521F00896;
	Mon, 30 Nov 2026 14:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050392;
	bh=iDdJEh5aIKPCWRJ9gFxdfnheRYGq8yyMlGemYnDVj0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NvysSoyMvdGchQFIg2JEToN/Op3FeEm5uu45gRzE2swS9BhF6o4AZTQLTP3wpJVTH
	 kIAgLcmFxGjNDMGllbBO6L9VIqqwFzpYNgmW6Z4FdxxZkJs2Z8lzQ0U6HB6nwrBPDH
	 fWP8NrrvGtO3696T8bCfU3TP9eG1xhCPYxoRxG0b2uMhXDkWxCsyQr1iN6eKc1qpg6
	 RSmGU85On7UR8bZsxdEw89aLLndSlwQWcWKKbm3o42BT3CkTiK9fhje40sxXRegx78
	 XnK0eGdj1Ek5WGdZjFJE5oSZSn8ITBhRI5zPAdZYE5/r+w050wg8cs6oirskvthdh0
	 qAxslVvjRpVJA==
Message-ID: <sashiko-outbox-241438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/11] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261130142534.219108-8-steven.price@arm.com>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-8-steven.price@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:53:11 +0000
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
- [Medium] KVM: arm64: cca: stale err_level and KVM_BUG_ON() on OOM in
  private unmap
--

commit ecf125967f6f8c4f0a2799914ef908db3d675dea
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Add Realm RTT mapping and invalidation helpers

This commit adds RMI Realm Translation Table (RTT) creation and shared/priv=
ate
range unmap helpers for CCA Realm stage-2 memory operations.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 140c7f9ab2c20..4690df0a5d29a 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

[ ... ]

> @@ -166,6 +286,198 @@ void kvm_realm_unmap_stage2_all(struct kvm *kvm)
>  	realm->stage2_unmapped =3D true;
>  }
> =20
> +static bool realm_unmap_cache_topup(struct kvm *kvm,
> +				    struct kvm_mmu_memory_cache *mc, int needed)
> +{
> +	int ret;
> +
> +	if (kvm_mmu_memory_cache_nr_free_objects(mc) >=3D needed)
> +		return false;
> +
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> +	write_unlock(&kvm->mmu_lock);
> +	ret =3D __kvm_mmu_topup_memory_cache(mc, KVM_PGTABLE_LAST_LEVEL, needed=
);
> +	write_lock(&kvm->mmu_lock);
> +
> +	return !ret;
> +}
> +
> +static void realm_unmap_shared_range(struct kvm *kvm,
> +				     unsigned long start,
> +				     unsigned long end,
> +				     bool may_block,
> +				     struct kvm_mmu_memory_cache *mc)
> +{

[ ... ]

> +			ret =3D realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (!ret) {
> +				/* Retry with the RTT levels in place. */
> +				next_addr =3D addr;
> +				break;
> +			}
> +			WARN_ON(ret !=3D -ENOMEM);
> +
> +			/* Splitting failed; unmap the entire existing block. */
> +			next_addr =3D ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +			end =3D max(end, next_addr + kvm_granule_size(err_level));
> +			break;
> +		}
> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}
> +
> +static void realm_unmap_private_range(struct kvm *kvm,
> +				      unsigned long start,
> +				      unsigned long end,
> +				      bool may_block,
> +				      struct kvm_mmu_memory_cache *mc)
> +{

[ ... ]

> +		case RMI_ERROR_RTT: {
> +			int err_level =3D RMI_RESULT_DATA_LEVEL(ret);
> +			int level =3D find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >=3D level) {
> +				/* Nothing present, so skip this RTT entry. */
> +				next_addr =3D ALIGN(addr + 1,
> +						  kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			if (may_block && realm_unmap_cache_topup(kvm, mc,
> +								 level - err_level)) {
> +				next_addr =3D addr;
> +				break;
> +			}
> +
> +			ret =3D realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (!ret) {
> +				next_addr =3D addr;
> +				break;
> +			}
> +
> +			/* A failed split cannot leave the backing pages mapped. */
> +			KVM_BUG_ON(1, kvm);
> +			next_addr =3D ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +			end =3D max(end, next_addr + kvm_granule_size(err_level));
> +			break;

[Severity: Medium]
Does an allocation failure during an RTT split in realm_unmap_private_range=
()
cause a stale err_level to be used and trigger a host kernel warning via
KVM_BUG_ON(1, kvm)?

When realm_unmap_cache_topup() needs to allocate objects, it drops and
re-acquires kvm->mmu_lock around __kvm_mmu_topup_memory_cache(), which uses
GFP_KERNEL_ACCOUNT.  If that allocation fails (for example under a memory
cgroup limit), realm_unmap_cache_topup() returns false even though
kvm->mmu_lock was released, so realm_unmap_private_range() proceeds directly
to realm_create_rtt_levels() with the pre-unlock err_level instead of
retrying rmi_rtt_data_unmap().

If realm_create_rtt_levels() then fails with -ENOMEM, KVM_BUG_ON(1, kvm)
emits a host WARN_ON_ONCE() splat on a __GFP_ACCOUNT allocation failure
instead of warning only when ret !=3D -ENOMEM and marking the VM dead with
kvm_vm_dead(kvm).

Also, if realm_create_rtt_levels() creates an intermediate RTT level before
failing at a deeper level during a multi-level split, the fallback in both
realm_unmap_private_range() and realm_unmap_shared_range() widens next_addr
and end using kvm_granule_size(err_level) rather than the granule size of
the last level reached.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130142534.2191=
08-1-steven.price@arm.com?part=3D7
