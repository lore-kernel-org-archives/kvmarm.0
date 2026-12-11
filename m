Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015743;
	b=mHKknTsjm0nSrdS9L2QItQSGjBmHVE/qzXbfpS2m/ZD+sSl2wN2FsWOwC1+Xos9dOfOE
	 vT3hFGdSL9vYVmQbxn6UL654T/I2wGqsDKX2cq6KoUU3Ulp6XqY+qHV42ZU/JGaphtSMt
	 4NA6JwT13je3P8AGtXWmLRbxd0Qlp7caHs/nRmJ+qpwqGU3u8kK6/KtqegsqzlaTw+Nyn
	 tlKf4P9EZR5rN+uTjskSLFPyOBsOGAzA5SOcafCK/cKZzGteN8aphRlNPxh48f1SKAD0X
	 RZBdbzWicfNat8MybKIVen1KEBWOK38Krlqjyknk4JqPnqZafc2m7vwymie8UBljJZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mGI4i0VSrPqtQJVm+TWMwQzBFEBtTC71YQhEh2G40pk=;
	b=VMIOdGnZkx7TyVSNwcg2c/itQ1PM8Pq/6Lo4THTaccCigh1FoU0ANobXB9XMaGfdDxux
	 uzQrZxn5a8/pGkLdyUjXX3Abtnz8X44xmTimpTYX1kYkCVuVgb+nZGcnlOQSTpmN79/3f
	 Gi6zCAV8lQliN7nsLYX8teGj34c08oMdP7JxHQ55ctA+isTK3z0Yp2reAWmWYleaQ7mX5
	 bjNOh/nUOenQdkaxQzFBVvO7GSVJaU71+3Z9PXoPTK+tuS+adUxZuH12urq3SuCZnRwg8
	 kINrnQsfgfnEq75sjTK5FVt2RWCfT9hsHSvLBJPoAD36SmLjNDPRHzz2ruq6Y1nIm4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZrphUv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5B3606A327;
	Fri, 11 Dec 2026 19:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZrphUv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC5A1F01562;
	Fri, 11 Dec 2026 19:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015743;
	bh=mGI4i0VSrPqtQJVm+TWMwQzBFEBtTC71YQhEh2G40pk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EZrphUv5Sr5H5qf/LmmhPLns0o5PHJIiItOrHmJGl/3hvKocEfSLYDizk8UglR+Sn
	 GNeQTtxjrO9ySuAI2sH7D1E0F647VjhOqaeOE1yI308/9YDq56LagpG7s/yi5ZKs0F
	 fJlZMvNp36Uhwgi7VLgw/8Ty+Bsl9qJOzrX8uAGaMFsZbKQnqjNvfgC24VKAelVqa8
	 2p6vvfgexs/CfcRcmZgV5LGmBnMVb+sqZ4ZnrnujSpxvZRQHb7bqMZ14TPvUUtl14S
	 Lh2l2qPEoW7jZUnYfs/GEBy2MqiZWtSkUydFA1XNSCdnCCulj5zWRbHf8iH/Q52g9/
	 VbJ5ZmQsl8exw==
Message-ID: <sashiko-outbox-264359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 31/31] KVM: arm64: selftests: Add test case for
 Partitioned PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-32-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-32-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:02:22 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/kvm: unpinned thread breaks PMU tests on
  heterogeneous arm64
- [Low] KVM: arm64: selftests: commit message falsely claims overflow
  interrupt tests
- [Low] selftests/kvm: main() silently skips Partitioned PMU tests
  without reason
- [Low] selftests/kvm: missing static qualifier on pmu_impl_str and
  test_pmu()
- [Low] selftests/kvm: create_vpmu_vm() duplicates
  vcpu_device_attr_set() helper
--

commit a10b3a36a65e7c92c502f77d31b6e86662c24be3
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: selftests: Add test case for Partitioned PMU

This commit extends the arm64 vpmu_counter_access KVM selftest to run again=
st
both the emulated vPMU and the Partitioned PMU, adding cycle counter checks
and HPMN0-aware validation of counter 0.

> Extend arm64/vpmu_counter_access to run all PMU counter access,
> PMCR.N validation, and overflow interrupt tests against both the
> emulated vPMU and the Partitioned PMU.

[Severity: Low]
Does vpmu_counter_access actually run any overflow interrupt tests?

The test only installs synchronous exception handlers and sets
KVM_ARM_VCPU_PMU_V3_IRQ for PMU initialization, without an IRQ handler,
guest vGIC setup, or any counter overflow checks.

> diff --git a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c b/to=
ols/testing/selftests/kvm/arm64/vpmu_counter_access.c
> index 22223395969e0..9028d08806540 100644
> --- a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
> +++ b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
> @@ -25,12 +25,28 @@
>  /* The cycle counter bit position that's common among the PMU registers =
*/
>  #define ARMV8_PMU_CYCLE_IDX		31
> =20
> +enum pmu_impl {
> +	EMULATED,
> +	PARTITIONED
> +};
> +
> +const char *pmu_impl_str[] =3D {
> +	"Emulated",
> +	"Partitioned"
> +};

[Severity: Low]
Should pmu_impl_str (and test_pmu() below) be marked static?  Neither is
used outside this file, and leaving them with external linkage without
declarations can trigger -Wmissing-declarations or sparse warnings.

[ ... ]

> @@ -409,6 +486,13 @@ static void create_vpmu_vm(void *guest_code)
>  		.attr =3D KVM_ARM_VCPU_PMU_V3_IRQ,
>  		.addr =3D (u64)&irq,
>  	};
> +	u32 partition =3D (impl =3D=3D PARTITIONED);
> +	struct kvm_device_attr part_attr =3D {
> +		.group =3D KVM_ARM_VCPU_PMU_V3_CTRL,
> +		.attr =3D KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION,
> +		.addr =3D (uint64_t)&partition
> +	};
> +	int ret;

[Severity: Low]
Can this use vcpu_device_attr_set() instead of building part_attr by hand
and calling vcpu_ioctl() directly?  test_create_vpmu_vm_with_nr_counters()
already uses that helper, and dropping part_attr also avoids reintroducing
uint64_t where the rest of the file uses u64.

[ ... ]

> @@ -434,8 +518,19 @@ static void create_vpmu_vm(void *guest_code)
>  	TEST_ASSERT(pmuver !=3D ID_AA64DFR0_EL1_PMUVer_IMP_DEF &&
>  		    pmuver >=3D ID_AA64DFR0_EL1_PMUVer_IMP,
>  		    "Unexpected PMUVER (0x%x) on the vCPU with PMUv3", pmuver);
> +	guest_context.has_hpmn0 =3D FIELD_GET(ID_AA64DFR0_EL1_HPMN0, dfr0) >=3D
> +				  ID_AA64DFR0_EL1_HPMN0_IMP;
> =20
>  	vcpu_ioctl(vpmu_vm.vcpu, KVM_SET_DEVICE_ATTR, &irq_attr);
> +
> +	ret =3D __vcpu_has_device_attr(vpmu_vm.vcpu, KVM_ARM_VCPU_PMU_V3_CTRL,
> +				     KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION);
> +	if (!ret) {
> +		vcpu_ioctl(vpmu_vm.vcpu, KVM_SET_DEVICE_ATTR, &part_attr);
> +		guest_context.pmu_partitioned =3D partition;
> +		pr_debug("Set PMU partitioning: %d\n", partition);
> +	}

[Severity: Medium]
Can this test fail spuriously on heterogeneous (big.LITTLE) arm64 hosts
because the test thread is never pinned to a CPU?

Without pinning affinity or calling KVM_ARM_VCPU_PMU_V3_SET_PMU, KVM binds
each VM to the arm_pmu of whichever CPU creates it.  When partitioning is
enabled, kvm_arm_pmu_v3_init() restricts kvm->arch.supported_cpus to that
PMU's CPUs.

If the scheduler migrates the thread to another PMU cluster before or
during run_vcpu(), KVM_RUN returns KVM_EXIT_FAIL_ENTRY
(KVM_EXIT_FAIL_ENTRY_CPU_UNSUPPORTED), and run_vcpu() aborts with
TEST_FAIL("Unknown ucall 0").

Even in EMULATED mode, migrating across clusters prevents the bound perf
event from counting and trips the new PMCCNTR_EL0 > 0 assertion in
test_cycle_counter().  Probing get_pmcr_n_limit() and running each test in
separate unpinned VMs can also mix counter limits across clusters.

Pinning the test thread to a single CPU (or the selected PMU's CPU mask)
would avoid these migrations.

[ ... ]

> +int main(void)
> +{
>  	TEST_REQUIRE(kvm_has_cap(KVM_CAP_ARM_PMU_V3));
>  	TEST_REQUIRE(kvm_supports_vgic_v3());
>  	TEST_REQUIRE(kvm_supports_nr_counters_attr());
> =20
> -	pmcr_n =3D get_pmcr_n_limit();
> -	for (i =3D 0; i <=3D pmcr_n; i++) {
> -		run_access_test(i);
> -		run_pmregs_validity_test(i);
> -	}
> +	test_pmu(EMULATED);
> =20
> -	for (i =3D pmcr_n + 1; i < ARMV8_PMU_MAX_COUNTERS; i++)
> -		run_error_test(i);
> +	if (kvm_supports_partition_attr() && get_pmcr_n_limit(EMULATED) > 0)
> +		test_pmu(PARTITIONED);
> =20
>  	return 0;
>  }

[Severity: Low]
Should this report a skip reason when Partitioned PMU testing is omitted?
When partitioning is unsupported or get_pmcr_n_limit(EMULATED) is 0,
main() silently returns 0 without telling test runners or CI logs which
prerequisite was missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D31
