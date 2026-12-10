Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892875;
	b=YvR/kUvRISvgSNxuFIYv4pdKLm1Vx3NJEQ6Wd4tFtGvW26gsQ4M3b/pA05lg8Cuab8ro
	 zldz2zdoV/74kllNE9WGoQxRF3JC7SYzWHiTnn9Hezj/pDCddmO5CSNddaiLYkobe6uSM
	 JuXslNmCNKFDwZBVH9wrtFqm8nejqY9YtcDxQFsCf/IdAaLAquIfGQOdp4rCRQKaB4/+A
	 d4mtNQytb/fDfZGZDxRcQXkqorJIzBQwYBCHmkisgIGaNXMjQ7taKapUWiZYOhIOinx33
	 ERJFEoQh46vj3rFkYf1iMY1o0pm586i+OUdTT0RrCSaZl2Inxr/HC5S5XXAH3m7z4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FrT+WaSW60K5v4pvUNxHYY+MJji+oS1vnYLtBpFpnMg=;
	b=zqWh14lSfHUwbomwwlbChRk/COgfvC+eEhSec4/4yyVb/nDpqShrm56m2es4+ZTZf5OK
	 oPXtDGf0O5g+gNJ/1Q2Ql6s+54tk6w+8/fWgzP/ZRn187UyS7TGWg8OBGs38RRdb2OTIT
	 qAfbEareD+8kvdKz+ER7lfzbeZmZPw192hypeME0LckEoF7GUeOf/+7ISYoPY2h3LPkrD
	 zrBbT+BupA2S/7b3nCFl0GtnAFOLnKkjE4x0Pkciz5DtyMouMDEFIxwTJ554/8a7wmtIt
	 wdFeSGEkzazehzI3Px2Edm1oUeSmyNdKfd2PVZFFycI8BWy9yuCipMWZQ5M6HWPbScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnin2ylo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DD460A2617;
	Thu, 10 Dec 2026 08:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnin2ylo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A101F00A1F;
	Thu, 10 Dec 2026 08:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892875;
	bh=FrT+WaSW60K5v4pvUNxHYY+MJji+oS1vnYLtBpFpnMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nnin2ylo/koB7XgkfZCuoyzTzFwqH2s55D3n4+1W2jbkaZKrhIx8nArQ1180+gZJr
	 nP4ALGu9q7EDR3ENl3MTaka2jeJwW+a2DQRKU9DtDXXAUtP/Wb01OFvWB+zrRuuQh6
	 UG0GyskKoTQY2sDRj8xq1WnmoROm6S4oSXXOxJvu5cbZdivWCeVarrHh/lFmhdbhZ4
	 1+AbOKw2DXu6/ah5ZDtOIewZV6lqXwiY3aOueNMYaWzBjb1oZMHurxmBjjjAPwl9mD
	 Yp/KD4wrPgejgfYUGDhdq2HzzpLZOUF+CxBf7yTAi2xtelrscsW+MJ5qggedOjr/Ij
	 yXWxVe8pnuiEA==
Message-ID: <sashiko-outbox-260584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/18] KVM: arm64: selftests: Add pkvm_mem_share
 hypercall test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210083513.2257593-10-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-10-fuad.tabba@linux.dev>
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
Date: Thu, 10 Dec 2026 08:54:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kvm: hardcoded 512 GiB PRESSURE_GPA in
  test_memcache_pressure() fails on 36-bit IPA hosts
- [Low] kvm: hugetlb_free_pages() ignores HugePages_Rsvd and aborts
  instead of skipping
- [Low] kvm: hardcoded 1 GiB GPA_BASE in test_hugetlb_refused() fails
  hugepage alignment
--

commit b5a00e2349c111e0f506fcb0b55069b24b80d04e
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add pkvm_mem_share hypercall test

This commit adds the pkvm_mem_share arm64 KVM selftest to exercise
MEM_SHARE, MEM_UNSHARE, HYP_MEMINFO, EL2 teardown zeroing of private
pages, hugetlb rejection, out-of-memslot shares, and stage-2 table
allocation under pressure.

> diff --git a/tools/testing/selftests/kvm/arm64/pkvm_mem_share.c b/tools/t=
esting/selftests/kvm/arm64/pkvm_mem_share.c
> new file mode 100644
> index 0000000000000..8c5738ba250df
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pkvm_mem_share.c

[ ... ]

> +/* The guest touches one page in each block of a memslot centered on 512=
G. */
> +#define PRESSURE_MEMSLOT	(GUEST_MEMSLOT + 1)
> +#define PRESSURE_PAGES		64
> +#define PRESSURE_SIZE		((u64)PRESSURE_PAGES * BLOCK_SIZE)
> +#define PRESSURE_GPA		(BIT_ULL(39) - PRESSURE_SIZE / 2)
> +#define PRESSURE_GVA		BIT_ULL(32)

[Severity: Medium]
Can PRESSURE_GPA exceed the VM's IPA space on 36-bit IPA hosts?

pkvm_vm_create_with_one_vcpu() uses VM_SHAPE_DEFAULT, which falls back to a
36-bit PA mode (64 GiB max IPA) when KVM_CAP_ARM_VM_IPA_SIZE is 36.  A
memslot centered on 512 GiB needs 40-bit IPA, so
kvm_arch_prepare_memory_region() rejects it with -EFAULT and aborts the tes=
t.

Centering the memslot on BIT_ULL(vm->pa_bits - 1), or skipping with a reason
when vm->pa_bits < 40, would avoid failing on 36-bit IPA hosts.

[ ... ]

> +static unsigned long hugetlb_free_pages(void)
> +{
> +	unsigned long nr =3D 0;
> +	char line[64];
> +	FILE *f;
> +
> +	f =3D fopen("/proc/meminfo", "r");
> +	TEST_ASSERT(f, "fopen /proc/meminfo");
> +
> +	while (fgets(line, sizeof(line), f)) {
> +		if (sscanf(line, "HugePages_Free: %lu", &nr) =3D=3D 1)
> +			break;
> +	}
> +	fclose(f);
> +
> +	return nr;
> +}

[Severity: Low]
Should hugetlb_free_pages() subtract HugePages_Rsvd from HugePages_Free?

HugePages_Free includes pages already reserved for existing mappings.  When
HugePages_Free equals HugePages_Rsvd, main() enters test_hugetlb_refused()
and __kvm_mmap() aborts with ENOMEM instead of skipping the subtest.

Subtracting HugePages_Rsvd, or probing with a MAP_HUGETLB mmap, would let
the subtest skip cleanly when no unreserved hugepages are available.

> +
> +/* A protected guest's pages must be swap-backed, so the first fault on =
a hugetlb page fails. */
> +static void test_hugetlb_refused(const char *name)
> +{
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +	u64 npages;
> +	int ret;
> +
> +	vm =3D pkvm_vm_create_with_one_vcpu(&vcpu, guest_touch_one_page);
> +	npages =3D get_backing_src_pagesz(VM_MEM_SRC_ANONYMOUS_HUGETLB) / vm->p=
age_size;
> +	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS_HUGETLB, GPA_BASE,=
 GUEST_MEMSLOT,
> +				    npages, 0);

[Severity: Low]
Will GPA_BASE fail hugepage alignment when the default hugepage size exceeds
1 GiB?

On a 64K-page host booted with default_hugepagesz=3D16G, GPA_BASE (1 GiB) is
not aligned to backing_src_pagesz, so vm_mem_add() aborts on
TEST_ASSERT_EQ(gpa, align_up(gpa, backing_src_pagesz)) before reaching
KVM_RUN.

Aligning the memslot GPA up to the default hugepage size and checking that =
it
fits within the VM's IPA space would prevent this assertion failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210083513.2257=
593-1-fuad.tabba@linux.dev?part=3D9
