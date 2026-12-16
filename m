Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406180;
	b=HaN3O1Hkr8/26D1OzQsfYSoIwHzNitE1TUxdTIxGiHN2gZVxzqQQFyGJOD9hOFX9yeVS
	 s+4yt70lCwqglT9s9r1+Hyjm2Agu0bQLFlh23esNEJPlQjS/vQWThuKOY/iXEsYSZSGbX
	 gsDG6968141Hec/1snGfOa+v359bqcUT+Z+uF9Gn90kRHkqR7JdcZe7iUgQtAupNt9Pmt
	 4lfkfXPS1TSnevOyE4lapHlvs4Haebw+Q8EMYhSI93iq+GjD+uVtWQBoDjyYGBcDLJprE
	 FesoJVSp5udy1lMryTAZByGZjuxLLjDZA0GHDIA81UeHzSTSbNqQkL4hukVake2it9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mU4337CrqSb/eppk5gp0XNuCYI/EqSRiwWzeOaF0PdM=;
	b=QelJB9p60xfFzqEyt7u4nJ7l0VUqyrmSfka8lC9+XkKvuxE8LYhpj+UbLWn9L1uZ7a0J
	 W3FP2KQZr6EYSqG8RHjbGPyOTW5HzEHaAvrnLG6ZCZQdUulMwZy0+m5ttC8vpZ1PnUIfz
	 l0WZ8iXSuhkuHo92garJJgHM5xiN8C4ZwzXUHgnWqmUBLBzVdYJ0BlruBYrRkAXahRgSM
	 ec5BxnPpfwxOpE44x8+U2P9SClUmO6q/Z4uK6g2PC4+A5Jex8D4oxuDmF6EeogOUuPxoE
	 HJ8+vqQuV38G8h3YArt9SK41XFUEwqcvf/2stesBLO3qh4EzlQD2IrWAT5kEQkT9HGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfL7uAgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EBB606A31D;
	Wed, 16 Dec 2026 07:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfL7uAgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4FB31F00936;
	Wed, 16 Dec 2026 07:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406180;
	bh=mU4337CrqSb/eppk5gp0XNuCYI/EqSRiwWzeOaF0PdM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cfL7uAgwy4im+579nYR9B4j3k1uVql3Pk+2EvuQ5JrR5cQZoTMD+7MZjnsAkbe8Dw
	 b6KFr6u5MVz5tP355/P5c/HOa4aT3TfomqndBj68z/HdOqUvcQt0GQ5prnQbI/VyB6
	 THQwftvsLnHQ4epCdPNHLrjz3yc+ShEvR2AuUY0MuD6nEDfz+CDN3uztkEMbtNsr0y
	 k1z0mnsR/Kpfuuv9uz32mKXzV+CHPukxMWu1cmwACe6jYH05y1AZf7Vn5pV9fPKrWr
	 1AU+K+LpURj+dlmxo8E/razsNgDG+Y9K6wlsyK38A9tlsnuJSfgKLupuLqcIxmkuD6
	 jLgAciMpFuE7g==
Message-ID: <sashiko-outbox-272375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] KVM: arm64: selftests: Test the stage-2 TLBIs by
 IPA of a guest hypervisor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261216-nv-selftests-v1-2-edf9df930080@pereq.eu>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
 <20261216-nv-selftests-v1-2-edf9df930080@pereq.eu>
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
Date: Wed, 16 Dec 2026 07:29:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/kvm: VM_MEM_SRC_ANONYMOUS prevents shadow block
  mappings in nv_s2_tlbi
- [Low] selftests/kvm: no_tlbios variant skips when FEAT_TLBIRANGE is
  absent
- [Low] selftests/kvm: question on IS DSB barriers around OS TLBIs in
  issue_tlbi()
- [Low] KVM: arm64: selftests: range TLBI length alignment with TTL=3D2 in
  add_cases()
--

commit eb99c2c74329a784261e60b990e5b7f92a14b525
Author: Dan Carpenter <dan@pereq.eu>

KVM: arm64: selftests: Test the stage-2 TLBIs by IPA of a guest hypervisor

This commit adds the nv_s2_tlbi_test selftest for KVM's emulation of
nested stage-2 TLBIs by IPA across granules, leaf levels, hints, ranges,
and dirty logging, as well as UNDEF behavior when TLB features are hidden
from L1.

> diff --git a/tools/testing/selftests/kvm/arm64/nv_s2_tlbi_test.c b/tools/=
testing/selftests/kvm/arm64/nv_s2_tlbi_test.c
> new file mode 100644
> index 0000000000000..5b16b11e1b227
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/nv_s2_tlbi_test.c

[ ... ]

> +static void issue_tlbi(u64 op, u64 xt)
> +{
> +	dsb(ishst);
> +
> +	switch (op) {
> +	FOR_EACH_TLBI_IPA(TLBI_SWITCH_CASE)
> +	case TLBI_NONE:
> +		break;
> +	default:
> +		GUEST_FAIL("Unknown TLBI op %lu", op);
> +	}
> +
> +	dsb(ish);
> +	isb();
> +}

[Severity: Low]
Does the architecture require Outer Shareable barriers (dsb(oshst) before
and dsb(osh) or dsb(sy) after) around the Outer Shareable stage-2 TLBI
variants (*OS and *OSNXS), rather than Inner Shareable dsb(ishst) and
dsb(ish)?

This rests on an architecture detail that could not be confirmed from the
kernel source.  If Outer Shareable barriers are required, issue_tlbi() does
not guarantee completion of the stage-2 TLBI before l1_hvc_handler() runs
invalidate_stage1() and set_leaf(leaf_new), which could allow stale stage-2
entries to survive.

[ ... ]

> +					for (ttl =3D 0; ttl < 4; ttl++)
> +						add_case(self, op,
> +							 range_xt(tg, 0, shapes[s].num, ttl, base),
> +							 start, end,
> +							 tg =3D=3D g->tlbi_tg &&
> +							 hits_leaf(self, start, end) &&
> +							 (!ttl || ttl =3D=3D leaf_level) &&
> +							 range_base_aligned(g, ttl, start));

[Severity: Low]
For a range stage-2 TLBI (RIPAS2E1* or RIPAS2LE1*) with TTL set to level 1
or 2, does the architecture require the encoded range size to cover or align
to the block size for that level, or is BaseADDR alignment alone enough?

This rests on an architecture detail that could not be confirmed from the
kernel source.  For shapes[0] (scale=3D0, num=3D0, covering 2 granules) at
TEST_IPA, range_base_aligned() only checks start alignment and sets
must_remove to true for ttl =3D=3D 2 on level-2 block variants, even though=
 the
range is smaller than a level-2 block.  If a sub-block range with TTL=3D2 is
not required to invalidate the block, the test will falsely fail whenever
KVM or hardware honors TTL on range TLBIs.

[ ... ]

> +	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, DATA_GPA, DATA_SL=
OT,
> +				    2 * self->leaf_size / vm->page_size,
> +				    variant->dirty_log ? KVM_MEM_LOG_DIRTY_PAGES : 0);

[Severity: Medium]
Does VM_MEM_SRC_ANONYMOUS prevent the non-dirty_log level-2 block variants
from ever getting shadow stage-2 block mappings?

In tools/testing/selftests/kvm/lib/kvm_util.c:vm_mem_add(),
VM_MEM_SRC_ANONYMOUS calls madvise(..., MADV_NOHUGEPAGE) whenever THP is
configured.  On arm64, kvm_s2_fault_map() can only promote anonymous memory
to a block mapping via transparent_hugepage_adjust(), which falls back to
PAGE_SIZE when MADV_NOHUGEPAGE is set.  As a result, both the ordinary and
dirty_log variants end up testing PAGE_SIZE shadow leaves rather than
contrasting block shadow mappings against split ones.

Using VM_MEM_SRC_ANONYMOUS_THP (when THP is configured) or hugetlb for the
non-dirty_log variants would allow KVM to install shadow block mappings.

[ ... ]

> +FIXTURE_VARIANT_ADD(nv_s2_tlbi_undef, no_tlbios) {
> +	.hide =3D F_OS | F_RANGE,		/* FEAT_TLBIRANGE needs FEAT_TLBIOS */
> +};

[ ... ]

> +	self->features =3D l1_features(self->vcpu);
> +	if (variant->hide & ~self->features)
> +		SKIP(return, "the L1 doesn't have the feature to hide");

[Severity: Low]
Does this skip condition spuriously skip the no_tlbios variant on systems
that implement FEAT_TLBIOS without FEAT_TLBIRANGE?

When ID_AA64ISAR0_EL1.TLB is ID_AA64ISAR0_EL1_TLB_OS, self->features has
F_OS set and F_RANGE clear, so (F_OS | F_RANGE) & ~self->features is
non-zero even though FEAT_TLBIOS is present and can be hidden.  Checking
if (variant->hide && !(variant->hide & self->features)) avoids skipping
no_tlbios when only F_OS is present while keeping the other variants
unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nv-selftes=
ts-v1-0-edf9df930080@pereq.eu?part=3D2
