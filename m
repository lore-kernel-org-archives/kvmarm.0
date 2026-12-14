Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242094;
	b=gsNkUSCKL2kyjSqdOh7/nl6vlPg/Qsudndsos/D1qlRq1qB9nMTwsf13irImVUQSsJJM
	 zOOw9kdBuILzsCIAyWRdYV51Q/kwDj/OUULNAUH7rmr8ZJtzS0/6D6QQqX8lR90wBjzK5
	 isd6wcXcKtS90fjmEqCI/zMqUMFn376Jb2UJLnax/3Iaxuz1yruaTyF7lDhgF8yjqbY+9
	 pJ0exuEPbUUmJBrndrXSrguyvWikPu2G87jCsVqSao5rs3Xp9bMwXfDhXm5R90Eu4poxt
	 ey0H6oTFFWHSibBv3zp14bYfd6pbhewlwkhrV6velJivb5SvEGoxLQqmV8NCN4aT8wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wP6LLVKXAh4z8fO5ItkrBBDC/utt2T4zfN95/kgMSxY=;
	b=LCT/DF1hpJ6MYMCEx89tyOjaRH11yvgZLXkHEsWqo/mCi9GB+WVAT6vatID14xk0Ub2E
	 6A9vPcNFpHe0t7dGtiXCYUesUv9r+upfWYXjbGrqPpvKRe1NUm9tOaAgAp7KiaP6YqJRE
	 LA+EcLal2BLkXQYKzsLOmJvd/I9yj5mi03LPfeoETzclxG1/ByDrH6z4M801VUFUDNdCe
	 AoAtCqB30OAlsRyvN1qmbIyyzCtEwJnQgjE0tnndt5FqRE2zftc7vtU0n1HWLvnQtA7YS
	 PfvA6XfsvXtx6CLnJ+ksOvpMUgyz5kloaHekag0fdGbyjUf7X95lj09K55DnryRWRMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jie9QX8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127B1606A32D;
	Mon, 14 Dec 2026 09:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jie9QX8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24821F00936;
	Mon, 14 Dec 2026 09:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242093;
	bh=wP6LLVKXAh4z8fO5ItkrBBDC/utt2T4zfN95/kgMSxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jie9QX8takoB+ZiBPOx6WOmFlqbuG/hkDx2xm07JawVtl+YZj76MFLfeQvrZMXzrc
	 ghEGY+6fGULnZw/0Ye7CdthRpJGy3QtvV4/zTxnKIP1HKbftEkbW401MTmiHChAiKG
	 RCC9N075G0Vq3EK+3IItr0f12deNGVq8Xe/h7SJtJTmQGZvd2IY56EjSRpdrCCEfpo
	 rqfx8k3++MeIf5hVOTeubyONZdkWw1lYTBa21ZtYnsQQXb0Bd6DLdqOTC7gQEIkRSo
	 dz+f42yK4H8/tqGI7sd7YbmLV42epk1Fjq6giQNRkllo7IgypPl33plvwHXzfjVUbW
	 cem/rPE8qAAAw==
Message-ID: <sashiko-outbox-268238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/18] KVM: arm64: selftests: Add pkvm_isolation
 host-access test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261214093625.3652669-15-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-15-fuad.tabba@linux.dev>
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
Date: Mon, 14 Dec 2026 09:54:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: selftests: double munmap of DATA_MEMSLOT in
  host_munmap()
--

commit f37aef3f9a5f9e92da190e47abda4264382a50ed
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add pkvm_isolation host-access test

This commit adds the pkvm_isolation arm64 KVM selftest to check that host
accesses to a protected guest's private memory fail or reclaim the page
without exposing guest data, and that MADV_DONTNEED, munmap(), and
non-protected VM faults leave the guest's memory intact.

> diff --git a/tools/testing/selftests/kvm/arm64/pkvm_isolation.c b/tools/t=
esting/selftests/kvm/arm64/pkvm_isolation.c
> new file mode 100644
> index 0000000000000..8ee92ea5c22ae
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pkvm_isolation.c

[ ... ]

> +static void host_munmap(void *hva)
> +{
> +	size_t locked =3D pkvm_host_locked_vm();
> +
> +	kvm_munmap(hva, DATA_SIZE);
> +	TEST_ASSERT_EQ(pkvm_host_locked_vm(), locked);
> +}

[Severity: Low]
Does this cause a double munmap() of DATA_MEMSLOT during teardown?

vm_create_with_data() registers DATA_MEMSLOT with
vm_userspace_mem_region_add(), so kvm_vm_free() -> __vm_mem_region_delete()
calls kvm_munmap(region->mmap_start, region->mmap_size) after host_munmap()
has already unmapped it.

If an intervening allocation (such as in pkvm_host_locked_vm()) reuses that
address range before kvm_vm_free(), the second munmap() silently unmaps
that live mapping.

Also, when vm->page_size exceeds MIN_PAGE_SIZE, DATA_SIZE is smaller than
region->mmap_size (DATA_PAGES * vm->page_size), so host_munmap() only
partially unmaps the backing region.

Managing the mapping manually with kvm_mmap() and
vm_set_user_memory_region2() avoids the second munmap() on teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093625.3652=
669-1-fuad.tabba@linux.dev?part=3D14
