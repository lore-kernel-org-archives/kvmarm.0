Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772216;
	b=5T/HLpfrHP/9/r9Y+OsUIerPoPR6ExklYDtzBB49KfELwxOLW31fmfZ4tlZ61iG08EqO
	 iaoFPAdpWNXlvt91Vu3TxjtD4msgqKU/5HaoPW23eme4JyqLHjcIv7yJiymn9pxdHUYj0
	 d65I0NVxhHzFSqg/w+LigAb7r1gcgw/lgziMYv3Vhu9nmkBqxLj0eTg44M9BTl4GEkL8z
	 S9pBkUGROiD8W2cp3u62M3HU1Ab/amZumd8nfXh3xWlMr07KqlncfJOnmf2hHCxaSbaup
	 b8JbpPQEemuLtOTU2ZRkIwsKqy0kPt7YdCedTAgqGPvlG0ROBiFhVCZ+QjAGsJUiWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pXV2mbNkosMshWaEDKnFXrERtRXHRr6N+0gU3F+mK4M=;
	b=QSjB112UXifVUxKiPY+opTqtslTUDNOppNasb42LLSPmGiw8ILhfsc6Q2vSY1PJKJmHQ
	 8IkOdHR2J64+2FJEVNicUjReHmXgJNIj9jTWsfrX0klmgeC7BUamvUyy2qxbPCBynvtv3
	 XWt2+wNfA6lfDsFaKSixSIaPc/g6Y8HwJ6ZNMw+mM1VzsgS5SgfBGpCQgLtd7EeuGSHGZ
	 +BzqQo+uP5CrRg8gcg4T9QXCa5YbW4ZBCG44RKEyIoDcGy7WfaPrha7pDMtS4BGTSh+Qt
	 ySCRBCOKXcEVFrkNsRVyHQYUw25H+4CfnkmeRVg8kgG7EF8/zHvp7kdhnsEIkMdCBAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4o5Qvfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15D1606A32D;
	Tue,  8 Dec 2026 23:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4o5Qvfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336841F0092B;
	Tue,  8 Dec 2026 23:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772216;
	bh=pXV2mbNkosMshWaEDKnFXrERtRXHRr6N+0gU3F+mK4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4o5QvfgZBTEShUwxhYwhVouQD/el+E7xS1I1F33P3txPz31iPmX6BmWkpzluYedm
	 G0NS0CVY0QzKBrNH2fpEqxeY23k/t9ZqagiU5/9Zb1sr/UyJ3NEYDvPFWeS/9FeQNQ
	 yN4Df7LRdAa5xdqdw1ylwrre9Ynvw4ym+ninmsz0nEojshFv4tVtLYRJE7FpH4dBgm
	 mHptC8S6RjYi2p/Zq8+3DbkyrmZ3Dn+leYMNvFMkVvz1li12F8pMCljFjPuHm5Ozs7
	 E6cvqWq7x6MTruHfILalrts4izK120GQkljQULmHt/DMcktGmiy+gqtjl+bPOF15Bj
	 3rmZ1Lr6xCYKw==
Message-ID: <sashiko-outbox-257655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261208230353.1005512-3-coltonlewis@google.com>
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-3-coltonlewis@google.com>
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
Date: Tue, 08 Dec 2026 23:23:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: O(N) spinlock scan in guest_s2_mapping_exists()
--

commit 356bced7199347ab4c3a1c05e3fa2e0eb32b6690
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries

This commit checks mmu->guest_s2_mappings under guest_s2_tracking_lock in
kvm_record_guest_s2_mapping() and frees the new entry if an identical
nested and canonical IPA mapping is already tracked.

> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 3dcf2ea54873e..29ca039a90e9c 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -904,6 +904,30 @@ static unsigned long s2_mapping_to_nested_start(stru=
ct kvm_guest_s2_mapping *map
>  	return mapping->nested.start & ~S2_MMU_IDX_MASK;
>  }
> =20
> +static bool guest_s2_mapping_exists(struct kvm_s2_mmu *mmu,
> +				    struct kvm_guest_s2_mapping *mapping)
> +{
> +	struct interval_tree_node *node;
> +
> +	for (node =3D interval_tree_iter_first(&mmu->guest_s2_mappings,
> +					     mapping->nested.start,
> +					     mapping->nested.start);
> +	     node;
> +	     node =3D interval_tree_iter_next(node, mapping->nested.start,
> +					    mapping->nested.start)) {
> +		struct kvm_guest_s2_mapping *curr;
> +
> +		curr =3D container_of(node, struct kvm_guest_s2_mapping, nested);
> +		if (curr->nested.start =3D=3D mapping->nested.start &&
> +		    curr->nested.last =3D=3D mapping->nested.last &&
> +		    curr->canonical.start =3D=3D mapping->canonical.start &&
> +		    curr->canonical.last =3D=3D mapping->canonical.last)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical=
_ipa,
>  				 gpa_t nested_ipa, size_t map_size,
>  				 struct kvm_guest_s2_mapping *mapping)
> @@ -924,6 +948,11 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *=
mmu, gpa_t canonical_ipa,
>  	tag_s2_mapping_mmu(mapping, mmu);
> =20
>  	guard(spinlock)(&kvm->arch.guest_s2_tracking_lock);
> +	if (guest_s2_mapping_exists(mmu, mapping)) {
> +		kfree(mapping);
> +		return;
> +	}
> +
>  	interval_tree_insert(&mapping->nested, &mmu->guest_s2_mappings);
>  	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappi=
ngs);
>  }

[Severity: High]
Can guest_s2_mapping_exists() turn kvm_record_guest_s2_mapping() into an
O(N) scan under guest_s2_tracking_lock?

Without issuing a TLBI, an L1 guest can alternate nested_ipa 0 between a
2MB read-only block and a 4KB writable page backed by distinct canonical
IPAs. On the L2 write fault, kvm_s2_fault_map() breaks the 2MB block into
an L3 table and records the 4KB entry without pruning prior ones.

Restoring the 2MB block in L1 and faulting at 0x1000 makes
stage2_map_walk_table_pre() collapse the L3 table back into a 2MB block
without removing the 4KB entry. Repeating this across distinct canonical
IPAs accumulates up to VM_RAM_SIZE / PAGE_SIZE entries at nested.start.

Each subsequent fault at that nested IPA then linearly walks all N entries
while holding guest_s2_tracking_lock and read-locking kvm->mmu_lock,
allowing an untrusted guest to stall host CPUs and starve host MMU
notifiers waiting for write_lock(&kvm->mmu_lock).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208230353.1005=
512-1-coltonlewis@google.com?part=3D2
