Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567112;
	b=VvEjw2f3NDeIwqq702PnLc3GrCOdbuYAGTCvdW4LBHzuEtG3SMVvka4JlbmdlPoe6dNY
	 EUTd2ph4DUfl+TbS1DjxA6TaMaSrgC5IvPvCYSuvy1hr2OJckRN9acKt8Y05S8Gwtr/29
	 vWPZAwp0xtHLPyt5k6OAujycdYjIVHps8/Dx9x49lGI9y/Bgp3tTj6Ki0TeMpHaG5eNrN
	 m64kxrzPp46ZxjLcJFRxvyzkR2D8FKdzINmcHqmUr620NxfXof0FfTVy1aLmc60aF0UpL
	 npj2i555TszMDrWd8dlR8P3a8jBnQCHbfTWyWWfkv2P/NjGoQJK156xNd3zhp71CMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sH+l0PXiXO61egggNXgsVqmG/i3AcXm9mR90LBu48Wg=;
	b=xhP/KZubScAogeDUhHaWmoVsvpyWrpW6X+FnmowEeopZE1M9nwTlsOtRw3qC90kFQs24
	 +Oq1DLhAZZ4S5pTNefM63cQuS69BnqkKBB/w1OF6XuAVPTaoCAhhSdA4m15j5y020y51v
	 MBOBB/DVd3/cFhrbqmfjPJkAnVEDsVdPAW1aJKsT6wrayFt8B9nRMz6xAU+OkeNS6fY/r
	 rWNSDVqYwJoDp87GG37Ql8sjc1dCBVDU+JldTBGs5KOR+cZLPxao85H4N/nPH2lwr9Om4
	 nk5Imwis7n0auaLCBJx+tMdePcdX4cQSq0GXCYRUGM/dtD2yzeXcQbriQeS7WqsuYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byJ9usfd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E97606A330;
	Sun,  6 Dec 2026 14:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byJ9usfd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE95E1F00A10;
	Sun,  6 Dec 2026 14:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567112;
	bh=sH+l0PXiXO61egggNXgsVqmG/i3AcXm9mR90LBu48Wg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=byJ9usfdgj6NrDBmFq9mVJ5FLMEhF2/MX+GkAYP6CmuCadv5C49cQe6Y1jmou8thR
	 uZk4emmDW0DIYqiD1S5RFizG2eps7j+V98J0t33ShVoTP4SkwBOy0KHevIaedCgAXI
	 q0YruReOoIMbuGSp/ThY83gBLU5E0aSb+Jt4Q9E0GYFkNMrYkUYBf+HkdFrmZZhrHz
	 LBlvNifKtIxlf50IdkVhcfx/qgZVbxBfaBt3RFv9h0PDuy4ULgiDeODsiMJNgWryJK
	 hQtbqYCeF2oNTnsiACOkSNFe0SBRdM9w8srA8JJAdzSFulW0CewHMK42AlC9DgLHNF
	 dnRL9jwbyoSDA==
Message-ID: <sashiko-outbox-252481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/10] KVM: arm64: selftests: Check SGI delivery after
 VGIC restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206135354.1519499-11-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
 <20261206135354.1519499-11-justin.he@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:25:11 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/kvm: vgic_sgi_restore uses raw printf and return 0
  instead of KTAP
- [Low] selftests/kvm: duplicated helpers and dead write in
  vgic_sgi_restore
--

commit d405672301fceefe08584b39139b8a4fe96fb964
Author: Jia He <justin.he@arm.com>

KVM: arm64: selftests: Check SGI delivery after VGIC restore

This commit adds the vgic_sgi_restore KVM arm64 selftest covering userspace
GICD_CTLR restore and SGI enable state with direct vSGIs.

> diff --git a/tools/testing/selftests/kvm/arm64/vgic_sgi_restore.c b/tools=
/testing/selftests/kvm/arm64/vgic_sgi_restore.c
> new file mode 100644
> index 0000000000000..7fc17e8e50f92
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/vgic_sgi_restore.c
> @@ -0,0 +1,306 @@

[ ... ]

> +static void run_vcpu(struct kvm_vcpu *vcpu, unsigned int cmd, unsigned i=
nt stage)
> +{
> +	struct ucall uc;
> +
> +	vcpu_run(vcpu);
> +	if (get_ucall(vcpu, &uc) =3D=3D UCALL_ABORT)
> +		REPORT_GUEST_ASSERT(uc);
> +	TEST_ASSERT_EQ(uc.cmd, cmd);
> +	if (cmd =3D=3D UCALL_SYNC)
> +		TEST_ASSERT_EQ(uc.args[1], stage);
> +}
> +
> +static void run_enable_test(int mode)
> +{
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +	u32 value;
> +	int gic_fd;
> +
> +	irq_received =3D false;
> +	vm =3D vm_create_with_one_vcpu(&vcpu, guest_code_enable);
> +	vm_init_descriptor_tables(vm);
> +	vm_install_exception_handler(vm, VECTOR_IRQ_CURRENT, guest_irq_handler_=
raw);
> +	vcpu_init_descriptor_tables(vcpu);
> +	gic_fd =3D vgic_v3_setup(vm, 1, 64);
> +	TEST_ASSERT(gic_fd >=3D 0, "Failed to create VGICv3");
> +	kvm_device_attr_get(gic_fd, KVM_DEV_ARM_VGIC_GRP_DIST_REGS, GICD_TYPER2,
> +			    &value);
> +	TEST_REQUIRE(value & GICD_TYPER2_nASSGIcap);

[Severity: Low]
Could run_test() reuse run_vcpu() and share the VM setup helper with
run_enable_test()?

run_to_sync() duplicates run_vcpu(vcpu, UCALL_SYNC, stage), and run_test()
inlines another copy of the same vcpu_run() and UCALL_ABORT handling for
UCALL_DONE.  The VM creation, descriptor table, IRQ handler, and VGICv3 set=
up
block is also duplicated verbatim between run_test() and run_enable_test().

Separately, irq_received =3D false in run_enable_test() only writes the host
copy of the global.  vm_create_with_one_vcpu() loads a fresh zero-initializ=
ed
.bss from the ELF image without copying host globals, so that store is dead.

[ ... ]

> +	for (unsigned int index =3D 0; index < ARRAY_SIZE(cases); index++) {
> +		if (argc =3D=3D 2 && strcmp(argv[1], cases[index].name))
> +			continue;
> +		run_test(cases[index].hardware, cases[index].enabled);
> +		printf("PASS: %s pending restore and IRQ delivery\n",
> +		       cases[index].name);
> +		completed++;
> +	}
> +	for (unsigned int index =3D 0; index < ARRAY_SIZE(enable_cases); index+=
+) {
> +		if (argc =3D=3D 2 && strcmp(argv[1], enable_cases[index].name))
> +			continue;
> +		run_enable_test(enable_cases[index].mode);
> +		printf("PASS: %s\n", enable_cases[index].name);
> +		completed++;
> +	}
> +	TEST_ASSERT(completed, "Unknown restore mode: %s",
> +		    argc =3D=3D 2 ? argv[1] : "");
> +	return 0;
> +}

[Severity: Low]
Should this test report results through the kselftest.h KTAP wrappers inste=
ad
of printing raw pass lines with printf() and returning 0 from main()?

test_util.h already includes kselftest.h, so main() can use
ksft_print_header(), ksft_set_plan(), ksft_test_result_pass(), and
ksft_finished() like other arm64 KVM selftests such as set_id_regs.c.

Probing GICD_TYPER2_nASSGIcap once up front before ksft_set_plan() instead =
of
calling TEST_REQUIRE() inside each subtest VM in run_test() and
run_enable_test() would also avoid creating a VM per subtest only to skip a=
nd
let ksft_exit_skip() emit a clean skip on non-GICv4.1 systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135354.1519=
499-1-justin.he@arm.com?part=3D10
