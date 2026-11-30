Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050723;
	b=T+f9M5awGmvA9jOvvqTpukPoNZ6nWZjBDJd00zhHYFXHyBmATxBUTo5SB5irBKmsssGI
	 RMPxuLNlq2kpOmfvk9ooLWvwaF8aUqoEq5p/aG79FH7Lt+glIxfhJATglWN+wcauyThsx
	 7P5jGIvRpo+Yy+T39WxZNNXJAPXvUVfiEgMIbS6yMWzu/4TBLow5XQE9qu6k5DUuod+6V
	 o/9ls52I115bvQNuX61+6ounLRhpnQBoIPH7O71JELcHSFWAHeHegr5tRcc23CRGNFpMy
	 pnbkxZQo5PXfzkuoA1JHSbDRujo5TS7Ps2y0ASS4hTVpxGJ8PQ9u5vlD3wNmI+80UoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=50K22Ts68glzBygdb+HcQpsc4YjZGLsx64xliFLv5vY=;
	b=dD2OXGeOxyzk2IvGprVUfhOT2UYR7Avoy6khz2c+UfsyA1cTtxnU2TJ0VOef2i/zY5hz
	 lfGijSklIuwKYDnaqasxNUKJQL6Rp9W82qGMUo5M79gQb5EmXZQX88PxMuW6UGDpyUNbQ
	 ggM2+1m29YhkAP5vAjtClaOWikUBiFWmb9qSF0bbQZuXy6fp/+qivKcoJAry4b0PiWWMq
	 l2vbHOEKhj1/LBd2qJAJkwQAVvFd2ytexQ9LjI6fJvAC9hlt2CE2lY3kvVIXtC9GQRI5p
	 ROhW6kHDIuh/tG1RMqFJoCVroV8XCx5kmT20mVrVc8L3UeITVGf/+rRnCVsMtRW8fSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8cD6OUv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F2E606A31C;
	Mon, 30 Nov 2026 14:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8cD6OUv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B1B1F00898;
	Mon, 30 Nov 2026 14:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050722;
	bh=50K22Ts68glzBygdb+HcQpsc4YjZGLsx64xliFLv5vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I8cD6OUvkwb0fzIgs2L/9q9rqkc6gwWpbwWP/SESKdeC9jFu6ID/iGF86+yMJenGZ
	 r/xkGUCSj7QOSSg4XKL2MSjhXTDU39eZxwwpVwQGtVneMBm5wzEsCzMTQiLwjohy4L
	 0APOLWLGzoCKarTpzwRHcND6Tw/O/8PRSI6rjTz5S00JQyLCSmQ5RfTJjvN7qKEyBR
	 eOedICs2Ou+HqRw9uwJ2W3/P/+ign0/1NLFta5m2ErM2d3qs6j4W7igzFVjPkvLYS2
	 DVvaKXzwZ0QjrXh8C9DPOb4PucBR+Nj/7mlQ1HDZqPVGtk30dfHiLye4EJghAYOo4H
	 rxdWsqt/B4ulw==
Message-ID: <sashiko-outbox-241452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261130142534.219108-11-steven.price@arm.com>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-11-steven.price@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:58:41 +0000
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
- [High] KVM: arm64: block mapping over child RTT fails in
  realm_map_unprotected()
--

commit 23c673437d9940025385704ad240e79450d0dcaa
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Support runtime faulting of memory

This commit adds runtime stage-2 fault handling for Realm VMs, mapping
private guest_memfd pages into the protected IPA range via the RMM and
shared guest_memfd or userspace-backed memslot pages into the unprotected
IPA range.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 4690df0a5d29a..ce1e7f9a8011c 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -478,6 +478,273 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm, =
unsigned long start,
>  	}
>  }
> =20
> +static unsigned long addr_range_desc(struct realm *realm,
> +				     unsigned long ipa, unsigned long phys,
> +				     unsigned long size, unsigned long state)
> +{
> +	unsigned long count =3D 1;
> +	unsigned long out;
> +	int rmi_size;
> +
> +	for (rmi_size =3D KVM_PGTABLE_LAST_LEVEL - realm->start_level;
> +	     rmi_size >=3D 0; rmi_size--) {
> +		unsigned long entry_size =3D rmi_addr_block_size_to_bytes(rmi_size);
> +
> +		if (size >=3D entry_size && IS_ALIGNED(ipa, entry_size) &&
> +		    IS_ALIGNED(phys, entry_size))
> +			break;
> +	}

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

> +	while (ipa < ipa_top) {
> +		unsigned long range_desc =3D addr_range_desc(realm, ipa, phys,
> +							   ipa_top - ipa,
> +							   RMI_OP_MEM_UNDELEGATED);
> +		unsigned long call_top =3D ipa + RMI_ADDR_RANGE_COUNT(range_desc) *
> +			rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(range_desc));
> +		unsigned long out_top;
> +
> +		ret =3D rmi_rtt_unprot_map(rd, ipa, call_top, flags, range_desc,
> +					 &out_top);
> +		if (ret < 0)
> +			return ret;
> +
> +		if (ret) {
> +			/* Create missing RTTs and retry */
> +			int level =3D RMI_RESULT_DATA_LEVEL(ret);
> +			int req_level =3D KVM_PGTABLE_LAST_LEVEL -
> +				RMI_ADDR_RANGE_BLOCK_SIZE(range_desc);
> +
> +			if (RMI_RESULT_STATUS(ret) =3D=3D RMI_BLOCKED)
> +				return -EAGAIN;
> +			if (RMI_RESULT_STATUS(ret) !=3D RMI_ERROR_RTT ||
> +			    ++retries > KVM_PGTABLE_LAST_LEVEL + 2 ||
> +			    level < realm->start_level)
> +				return -ENXIO;
> +
> +			/* Replace an existing mapping to update its permissions. */
> +			if (level >=3D req_level) {
> +				realm_unmap_shared_range(kvm, ipa, ipa_top, false,
> +							 memcache);
> +				continue;
> +			}

[Severity: High]
Can realm_map_unprotected() fail with -ENXIO when installing a block
mapping over an IPA range that already has a deeper child RTT table?

When realm_s2_fault_map() promotes mapping_size to PMD_SIZE for a THP
(for example, on a write fault or after khugepaged collapse in a 2MB
range where a 4KB page was previously faulted in), addr_range_desc()
selects a block mapping at req_level =3D 2.  Because a level 3 RTT table
already exists, rmi_rtt_unprot_map() fails with RMI_ERROR_RTT and returns
level >=3D req_level.

realm_unmap_shared_range() only calls rmi_rtt_unprot_unmap() to clear
leaf entries and does not destroy or fold the empty child RTT table.
Each retry therefore attempts the same level 2 block mapping over the
still-present table entry until retries exceeds KVM_PGTABLE_LAST_LEVEL + 2
and KVM_RUN fails with -ENXIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130142534.2191=
08-1-steven.price@arm.com?part=3D10
