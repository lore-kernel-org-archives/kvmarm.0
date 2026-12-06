Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566579;
	b=2LmaYuvKdQNa/LCzmZHUEK6Q+qyadvgXHdz9vBm5pkkcYOv9nXxgOBD8j5giJv8nmmd7
	 Ek1E4dXGnNBBm4xTQSFAHosqSYfSFxY45wJDOWCi8/YbVoI7hp96xmKoAwg+hYxUTyqDS
	 R/MY+VaIyco3kwt5k12CizXU1bTl3jH1zKvXGT6XNhiZKDjt44JwI3xOBm+DWFp/P1n+J
	 3xD+lQvnZEWQmQj0QSYWEtm+PKVH1ckNdtVxmcJWd+AAsy6m3Xz3FNXvZ7O+Q2NWNnKYW
	 ZrwwGN78taTaLRbSNxRU3MdQ3LK+zl3M1Lnb331g2auJT+N2q+o8hV6yDj8bEsT7Y9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cupAbMojuwjzPQ0s8BbVTEM+FdHLzb3lkkgmS6/8CAA=;
	b=rmzyTkjfGPOwcTH1UKEKE9ZwsTYdmj86lQ3aRHAFHaIZjP8Bl2XXq8/D0yXfBbruKSwN
	 xDvlVdidrxmmdTF6mEGrWllpi4ESiD7JTf5Cwcz8nAFa8asZM63FDW6ZXfSyJG0rK3sMi
	 3dikpar9D0O4IiaPAbROJ/mYKcawAfLFCkjVEjnJyIy6xEYgHD7+mSjIjov3GCbFZ1cll
	 XxS9W8Rqeyr/2bELXcMJL6aht8nWt/arD3VxSdjUWumL3hChQZc+8qjheIfFCryb9L+5R
	 f0BS1TfLrxr9dHDpsyZeVBRFswq4GhcpXA9f5LUpNNmD//N3Yq9T/pFYnkwpZf3Ie4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNF4zjhH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CA3606A31F;
	Sun,  6 Dec 2026 14:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNF4zjhH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5931F0092B;
	Sun,  6 Dec 2026 14:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566579;
	bh=cupAbMojuwjzPQ0s8BbVTEM+FdHLzb3lkkgmS6/8CAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RNF4zjhHnKoSEsZs5haFBZoxmw0NJgT3TJWlWfB5ceL5SRkfIDN8HLVWZp5XCnwuj
	 Yt+4r4OFHljti3JKfbjJJF3QqXKBZnDwzRNSyAbY2wjBkUsqCANhrsb3RMJrYnDDRt
	 oxum+ppJvVgazjby1fnd4URWtSUirmLZOjHI0Z778ce9qEf8G/YBYG3XMDp+pdf3MK
	 0OWYWp7ukzF7JvSno+Wf3w7lZcbPobAiwM0v380REG9WqwTBldEyrB7PArdvHYBrgD
	 LmNbQCWmiun4zPcYHp/r/xJDCKjxhnWyL0iLjUHXIVJyo9S19JSrpPk8HJVpeIunEO
	 oodJ4CnGlZ2ig==
Message-ID: <sashiko-outbox-252476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] KVM: arm64: selftests: Add vgic_dist_reenable
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206135354.1519499-10-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
 <20261206135354.1519499-10-justin.he@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:16:18 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: arm64: selftests: SPI_ID left edge-triggered in
  guest_code()
- [Low] KVM: arm64: selftests: setup_its_data() identity-maps top-of-IPA
  cmdq
- [Low] KVM: arm64: selftests: standalone vgic_dist_reenable instead of
  vgic_irq
- [Low] selftests/kvm: vgic_dist_reenable main() skips kselftest.h
  result wrappers
- [Low] selftests/kvm: spin_ms() duplicates shared udelay() helper from
  delay.h
--

commit 1bde73a13c36877a81dba68031ff3f74d2279755
Author: Jia He <justin.he@arm.com>

KVM: arm64: selftests: Add vgic_dist_reenable test

This commit adds an arm64 KVM selftest checking that a level SPI, the
virtual timer PPI, and an ITS LPI made pending while GICD_CTLR.EnableGrp1
is clear are delivered once the distributor is re-enabled.

> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/sel=
ftests/kvm/Makefile.kvm
> index 17a4256e90819..b51cdf07cb9cc 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -194,6 +194,7 @@ TEST_GEN_PROGS_arm64 +=3D arm64/set_id_regs
>  TEST_GEN_PROGS_arm64 +=3D arm64/smccc_filter
>  TEST_GEN_PROGS_arm64 +=3D arm64/stage2_block_transitions
>  TEST_GEN_PROGS_arm64 +=3D arm64/vcpu_width_config
> +TEST_GEN_PROGS_arm64 +=3D arm64/vgic_dist_reenable
>  TEST_GEN_PROGS_arm64 +=3D arm64/vgic_init
>  TEST_GEN_PROGS_arm64 +=3D arm64/vgic_irq
>  TEST_GEN_PROGS_arm64 +=3D arm64/vgic_its_save

[Severity: Low]
Should this distributor re-enable test be added as a subtest in
arm64/vgic_irq.c rather than as a new standalone binary?

vgic_irq.c already hosts focused GICv3 enablement and timer/SPI delivery
subtests (guest_code_asym_dir, guest_code_group_en, guest_code_timer_spi),
so extending it would avoid maintaining another standalone selftest
executable for a single scenario.

> diff --git a/tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c b/too=
ls/testing/selftests/kvm/arm64/vgic_dist_reenable.c
> new file mode 100644
> index 0000000000000..c3a05cc9c007a
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c

[ ... ]

> +static void spin_ms(unsigned int ms)
> +{
> +	u64 end =3D timer_get_cntct(VIRTUAL) + msec_to_cycles(ms);
> +
> +	while (timer_get_cntct(VIRTUAL) < end)
> +		cpu_relax();
> +}

[Severity: Low]
Can this use udelay() from include/arm64/delay.h instead of adding a local
spin_ms() helper?

delay.h already provides udelay(), which also uses wrap-safe subtraction
against the virtual counter rather than comparing against an end value.

[ ... ]

> +static void guest_code(void)
> +{
> +	u32 ctlr;
> +
> +	gic_init(GIC_V3, 1);
> +	guest_setup_lpi();
> +	ctlr =3D readl(GICD_BASE_GVA + GICD_CTLR);
> +	gic_irq_enable(SPI_ID);
> +	gic_irq_enable(vtimer_irq);

[Severity: Medium]
Is SPI_ID left configured as edge-triggered here instead of level-sensitive?

kvm_vgic_dist_init() zero-initializes dist->spis, leaving irq->config at
VGIC_CONFIG_EDGE (0), and gic_init() does not program GICD_ICFGR.

Without calling gic_irq_set_config(SPI_ID, false) before
gic_irq_enable(SPI_ID), kvm_vgic_inject_irq() sets pending_latch instead
of line_level on SYNC_SPI_RAISE and vgic_validate_injection() drops
SYNC_SPI_LOWER, so the level-sensitive SPI path is never actually tested.

[ ... ]

> +static void setup_its_data(struct kvm_vm *vm)
> +{
> +	size_t pages_64k =3D vm_calc_num_guest_pages(vm->mode, SZ_64K);
> +	/* Device, collection and LPI property tables, command queue, ITT, LPI =
pending table */
> +	size_t sz =3D 6 * SZ_64K;
> +	gpa_t base =3D ((vm_compute_max_gfn(vm) + 1) * vm->page_size) - sz;
> +	u8 *prop;
> +
> +	vm_override_mem_region(vm, MEM_REGION_TEST_EXTRA, VM_MEM_SRC_ANONYMOUS,
> +			       base, TEST_MEMSLOT, sz / vm->page_size);
> +
> +	its_data.device_table =3D vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_=
TEST_EXTRA);
> +	its_data.collection_table =3D vm_phy_pages_alloc(vm, pages_64k, MEM_REG=
ION_TEST_EXTRA);
> +	its_data.cmdq =3D vm_phy_pages_alloc(vm, pages_64k, MEM_REGION_TEST_EXT=
RA);
> +	virt_map(vm, its_data.cmdq, its_data.cmdq, pages_64k);
> +	its_data.cmdq_va =3D (void *)its_data.cmdq;

[Severity: Low]
Can identity-mapping its_data.cmdq at the top of IPA fail when the default
guest mode has 52-bit PA and 48-bit VA?

On hosts without 4K granule support and with 52-bit IPA,
guest_modes_append_default() selects VM_MODE_P52V48_16K or
VM_MODE_P52V48_64K, placing its_data.cmdq near 1ULL << 52 outside the
48-bit GVA range and triggering the valid-GVA assertion in _virt_pg_map().

In addition, its_install_table() ORs raw GPAs directly into GITS_BASER
without GITS_BASER_PHYS_52_to_48(), so bits [51:48] would collide with the
read-only Entry_Size field.  Placing the ITS memslot within 48-bit IPA
(and min(pa_bits, va_bits)) avoids both problems.

[ ... ]

> +		case UCALL_DONE:
> +			pr_info("PASS: SPI, vtimer and LPI made pending while the distributor=
 was disabled were delivered\n");
> +			close(its_fd);
> +			kvm_vm_free(vm);
> +			return 0;

[Severity: Low]
Should main() report test results through the kselftest.h wrappers
(ksft_print_header(), ksft_set_plan(), ksft_test_result_pass(), and
ksft_finished()) instead of printing a custom PASS line and returning 0?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135354.1519=
499-1-justin.he@arm.com?part=3D9
