Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273566;
	b=hBhT0eK5Rk8Rh+ieFxq3Ol5unB7YjGQkVxbYXmIve3KYt2TesT0itD7Fgbrw0QOWcvm+
	 eTmeeIiwAVx599XpoZH8svG4Pns9v7WRQ3f2AAU9+3H04jygRFVmDTXl/zqAHtNyNRfOT
	 m6BBWTAP/+c+3TcL4XrOJ0E1FjJpLVQC277MwpEP+cCIKpQALTad5ia58qXYUo5fANuQn
	 1h6fLOi/Q+tFFwZxEy+C8ExsUzcNV7yyTBoXBeeVT+jTnERXqk84wK14recthmxpMBUYp
	 HyiI82MbVCbuIB8AtsNmHyAB9ilEreRx0YknXDYBNVB4P9/7fSMoGQ2NxPotqsaH1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8KDqtcfrGCACeTKhDSOn8thYe1q9lm8mz5PreyO61Yc=;
	b=uE/aLfjQc8/UPLWhIPdIGJRz3pYsn2ELoj/23p9mlK39aGLhIy9PgQ4Yy2cPfzdYQkIk
	 825fsRii8ZT9cXMU84E7AyFq9TdxN1Qoxm2lTvqDsI08uiCMAKv1Rm7++25FfNLWDMQ9u
	 dlUDenWCOTLHIS6Lw+iTDOpaEo2E2Jumh1cZpNaiMGyxNF5S1/pvl/z9WYGBlzZZ1mL6l
	 sfbYVc4ZIO4ZgwNbokNnAWR/ITjtkJi+/EKSU33QvUUbR9gTuMevi3U/0WsjQhiIJyviG
	 3H0jjJjK9SJyKj8A/QsGKTITtKD0mOGln5m5C5iKP84Z6P/6IF4WG7uyvAeXlFRinUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsR9ebpE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4DE606A31A;
	Sat, 26 Dec 2026 08:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsR9ebpE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE9E61F000D9;
	Sat, 26 Dec 2026 08:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273565;
	bh=8KDqtcfrGCACeTKhDSOn8thYe1q9lm8mz5PreyO61Yc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IsR9ebpEiJyYrxpaxfvjMwXCJcRdRh7yhNkyzJOQZH1IInjSx91WKfLM6BOfzB/lT
	 LLWmLzb+2iDnwd6tQFibMbPqmi6XGJKe353AzcZ2AqOATDBiJRZ7hwQUVwapU1neCc
	 j/rAgusoK/FzFLSMaMoNKNg5bIS4OHaiulQ+EkexHXCdOCVc9MP+Kztqs0fjVIM//N
	 aGq/+EaSVJg4hU8AGuepKt2/old21jGfOE8uIpZJjkwH05US+apXl46/T/azIc7VVh
	 Nryl4YOjg4+7zZorpMDiBGGt9GnJGE47d7h2VgthIssko5xQAXNER9Aqv17yoyXwsV
	 b/uHaTh9cx/pg==
Message-ID: <sashiko-outbox-288738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/13] KVM: arm64: selftests: Add HDBSS buffer size
 ioctl interface test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-14-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-14-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:26:05 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] KVM: arm64: unlocked dirty_ring_size check in
  kvm_vm_ioctl_enable_cap()
- [Medium] KVM: arm64: HDBSS cap advertised when kvm_supports_hafdbs()
  is false
- [Low] selftests: kvm: arm64: hdbss_test lacks TAP wrappers and
  silent-skips cases
- [Low] selftests: kvm: arm64: hdbss_test hard-asserts lazy HDBSS
  teardown detail
- [Low] selftests: kvm: hardcoded SZ_64K in test_set_after_vcpu() is
  no-op on 64K
- [Low] selftests: kvm: unsigned long long passed to %lld in
  hdbss_test.c
--

commit 8e463876fb875eb5d88044beff916b7106d8922a
Author: Tian Zheng <zhengtian10@huawei.com>

KVM: arm64: selftests: Add HDBSS buffer size ioctl interface test

This commit adds the arm64/hdbss_test KVM selftest to exercise the
KVM_CAP_ARM_HDBSS_BUFFER_SIZE ioctl interface, including capability
queries, size validation, active-buffer rejection, and dirty-ring size
derivation.

> diff --git a/tools/testing/selftests/kvm/arm64/hdbss_test.c b/tools/testi=
ng/selftests/kvm/arm64/hdbss_test.c
> new file mode 100644
> index 0000000000000..afba39a7cdaec
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/hdbss_test.c

[ ... ]

> +static void test_vm_query_after_set(u64 set_size)
> +{
> +	struct kvm_vm *vm;
> +	long ret;
> +
> +	vm =3D vm_create_barebones();
> +	TEST_ASSERT_EQ(hdbss_set(vm, set_size), 0);
> +	ret =3D hdbss_vm_query(vm);
> +	TEST_ASSERT(ret =3D=3D (long)set_size,
> +		    "Per-VM HDBSS query after set returned %ld, expected %lld",
> +		    ret, (unsigned long long)set_size);
> +	kvm_vm_free(vm);
> +}

[Severity: Low]
Should this format specifier be %llu instead of %lld to match the
(unsigned long long) cast?  The same mismatch appears in test_set_valid(),
test_set_invalid(), and test_ring_derives_size(), which triggers
-Wformat-signedness warnings and would print u64 values with bit 63 set as
negative.

[ ... ]

> +static void test_set_after_vcpu(void)
> +{
> +	struct kvm_vm *vm;
> +	int ret;
> +
> +	vm =3D vm_create_barebones();
> +	__vm_vcpu_add(vm, 0);
> +	ret =3D hdbss_set(vm, SZ_64K);

[Severity: Low]
Does hardcoding SZ_64K turn test_set_after_vcpu() into a no-op on 64KB
page kernels?  Since kvm_arch_init_vm() initializes hdbss_buffer_size to
PAGE_SIZE, kvm_vm_ioctl_enable_cap() short-circuits the
kvm_any_vcpu_hdbss_buffer() check when size already equals
hdbss_buffer_size.  Using HDBSS_DEFAULT_SIZE * 2 (as in
test_set_after_enable()) and checking hdbss_vm_query() would exercise an
actual size change across all page sizes.

[ ... ]

> +	ret =3D hdbss_set(vm, HDBSS_DEFAULT_SIZE * 2);
> +	TEST_ASSERT(ret =3D=3D -1 && errno =3D=3D EBUSY,
> +		    "Setting a different size with HDBSS enabled should fail with EBUS=
Y, got ret=3D%d errno=3D%d",
> +		    ret, errno);

[Severity: Medium]
Can this assertion fail on a VHE FEAT_HDBSS host booted with
CONFIG_ARM64_HW_AFDBM=3Dn or with ARM64_WORKAROUND_AMPERE_AC03_CPU_38
active?

In arch/arm64/kernel/cpufeature.c, ARM64_HAS_HDBSS is registered outside
CONFIG_ARM64_HW_AFDBM, so system_supports_hdbss() can be true while
kvm_supports_hafdbs() is false.  Because kvm_arch_vm_ioctl_check_extension()
in arch/arm64/kvm/arm.c gates KVM_CAP_ARM_HDBSS_BUFFER_SIZE solely on
system_supports_hdbss(), the capability is advertised and
TEST_REQUIRE(hdbss_supported()) passes, yet kvm_arch_update_hw_dirty_mode()
in arch/arm64/kvm/mmu.c returns early when !kvm_supports_hafdbs() without
allocating HDBSS buffers, so hdbss_set() succeeds instead of returning
EBUSY.  kvm_cpu_dirty_log_size() in arch/arm64/kvm/mmu.c has the same
gating mismatch and reserves dirty-ring space for HDBSS even when it
cannot be enabled.

[ ... ]

> +	/* The vCPU never processes the reload, so the buffers stay held. */
> +	vm_mem_region_set_flags(vm, 1, 0);
> +	ret =3D hdbss_set(vm, HDBSS_DEFAULT_SIZE * 2);
> +	TEST_ASSERT(ret =3D=3D -1 && errno =3D=3D EBUSY,
> +		    "Setting a different size after clearing the dirty-logging flag wi=
th the vCPU idle should fail with EBUSY, got ret=3D%d errno=3D%d",
> +		    ret, errno);

[Severity: Low]
Does hard-asserting EBUSY here tie the selftest to KVM's current lazy
teardown implementation in kvm_handle_reload_stage2()?
Documentation/virt/kvm/api.rst documents EBUSY after a disable as a
transient condition while a vCPU still holds a buffer, not a mandatory
contract for idle vCPUs, so eagerly freeing idle vCPU buffers in the
future would break this test.

[ ... ]

> +static void test_mutex_dirty_ring_then_hdbss(void)
> +{
> +	struct kvm_vm *vm;
> +	int ret;
> +
> +	vm =3D vm_create_barebones();
> +
> +	/* 256KiB: above the one-page floor on any arm64 page size. */
> +	vm_enable_dirty_ring(vm, 16384 * sizeof(struct kvm_dirty_gfn));
> +
> +	ret =3D hdbss_set(vm, HDBSS_DEFAULT_SIZE);
> +	TEST_ASSERT(ret =3D=3D -1 && errno =3D=3D EINVAL,
> +		    "Setting HDBSS after dirty ring should fail with EINVAL, got ret=
=3D%d errno=3D%d",
> +		    ret, errno);
> +	pr_info("HDBSS after dirty ring: correctly rejected\n");
> +	kvm_vm_free(vm);
> +}

[Severity: Medium]
Can concurrent ioctls bypass the dirty-ring exclusion tested here due to
an unlocked kvm->dirty_ring_size check in arch/arm64/kvm/arm.c (from
commit "KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode")?

kvm_vm_ioctl_enable_cap() checks kvm->dirty_ring_size before taking
kvm->lock and does not re-check it under the lock:

CPU0                            CPU1
kvm_vm_ioctl_enable_cap()
  if (kvm->dirty_ring_size) /* 0 */
                                kvm_vm_ioctl_enable_dirty_log_ring()
                                  mutex_lock(&kvm->lock)
                                  kvm->dirty_ring_size =3D 4096
                                  mutex_unlock(&kvm->lock)
                                kvm_vm_ioctl_create_vcpu()
                                  ...
                                  kvm_arch_update_hdbss_buffer_size()
                                  kvm_dirty_ring_alloc()
  mutex_lock(&kvm->lock)
  kvm->arch.hdbss_buffer_size =3D SZ_2M  <-- overwrites derived size
  mutex_unlock(&kvm->lock)

Because no memslot has dirty logging enabled yet,
kvm_any_vcpu_hdbss_buffer() returns false and CPU0 overwrites
hdbss_buffer_size with up to SZ_2M on a VM whose dirty ring only reserved
space for the smaller derived buffer.  Once dirty logging runs,
kvm_flush_hdbss_buffer() -> kvm_dirty_ring_push() overflows the ring
capacity, triggering WARN_ON_ONCE(kvm_dirty_ring_full(ring)) and
overwriting unharvested dirty-ring entries.  Re-checking
kvm->dirty_ring_size under kvm->lock closes this window.

[ ... ]

> +	if (getpagesize() =3D=3D SZ_4K) {
> +		test_ring_derives_size(256, SZ_4K);
> +		test_ring_derives_size(512, SZ_4K);
> +	}
> +	test_ring_derives_size(8192, SZ_32K);
> +	test_ring_derives_size(65536, SZ_256K);	/* 1MiB ring: the cap */
> +	test_ioctl_superseded_by_ring();
> +
> +	pr_info("\nAll HDBSS ioctl interface tests passed!\n");
> +	return 0;
> +}

[Severity: Low]
Should main() report results through the kselftest.h TAP helpers
(ksft_print_header(), ksft_set_plan(), ksft_test_result_pass(),
ksft_finished()) instead of hand-rolled pr_info() banners and a bare
return 0?  In addition, on 16KB and 64KB page hosts the two tiny-ring
cases are silently skipped instead of calling ksft_test_result_skip()
with a reason string explaining that 4KB pages are required.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D13
