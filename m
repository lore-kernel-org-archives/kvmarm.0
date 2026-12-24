Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100914;
	b=umslzKlrs9B8CBrVkMC5BW9jIPV7MHqkDWyXXkwr7bJSBrCSn3GunxEBvpyzst58jX8O
	 fmOR4a+iMFRhxxHkfdGPYkfSSKes9Dvp/79tLeRMsjhf3dx0KwUULZBMerwRPnw58PBl7
	 AVo72IwawE4JqLFW/hHg2tB7F0VB0f165m07mtM8op5GuO97wEe5WnOvL5lg1HPvWH17I
	 WhNeOxKGSuEKTJuB9JzQPCGR/k6tL5I5wrgUNzRemR4ELTq/WhsXRX24/GhVU9BvQc6XP
	 hDirDDOO+A8xd31fCTwWALfcN6Hp5Nu6BJH012nlM6HrEIcr+LucUjl2HXVJJeU3tWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ep7Qy7e+MfAYLJRK7bEffY+qKsxRcP060AfULMQzPgM=;
	b=Z1XPRKn+ALPkf64tZ+VFwLSVcYUfHq4bLZAXuglRZRUA9XP8g58r/T2N2Cn0TiEEagSg
	 BeEiwUmEXGjAnMcbkEGV42CdMmRx7vBTN3ShmtigXv6gLzEkOcxsdcNb1dVL0/znZ4ytE
	 7/nCgCdyGR2+xWWWtv+945uDP/ZRbotYr8VecOgu+yzhdHpZ1MuW3fFVyQMImdAtaAJkn
	 ixL0n7KA+9+0rvWaUbqAR5n5k5ZtF0OtbEcfuyXkHSj9rWgmEB5Jq85nDgBEnG0aD6ErG
	 N70ymkbC6L58QYn0IJkfZpbC++Da8VCGv4pryC0wlV+9QFFvB84wWKL/902tx+fovxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoSmjBoZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F64B606A31A;
	Thu, 24 Dec 2026 08:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoSmjBoZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5F81F000D9;
	Thu, 24 Dec 2026 08:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100913;
	bh=ep7Qy7e+MfAYLJRK7bEffY+qKsxRcP060AfULMQzPgM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VoSmjBoZRlrJKiEcZPBlynhzGN8+MSLNVl+/6+Vl/kIhvqYCDCm2DAeTEPL2vBtzl
	 FVNtSyv1ZsNOPDmgtZRMpgwSk9XK113Kuy+C1I3H+nZVc0QYfdevyDcOIk6NOr4F31
	 52Ahn5GbGLukc8gYDtwHD9Z98dLj8pq9UIlGHtCYhUNStPGRzoBljmV+Vmu/b+gaJg
	 mizYyBwASWBM/G33xrovw+1lAbIA4FqwhCKWbg2uNLFpbBVKOAGO0a0dDiX4fGzf5Z
	 O1e77TrWoa7qv8A5Vok/DjKYA8frtl8nwfIcWJMxckxt9uW5ueMpG4YirqdYWpagqW
	 WHKErcTiczszw==
Message-ID: <sashiko-outbox-287064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: selftests: arm64: Test nested GICv3
 ELRSR/EISR/MISR emulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261224080832.2582690-3-justin.he@arm.com>
References: <20261224080832.2582690-1-justin.he@arm.com>
 <20261224080832.2582690-3-justin.he@arm.com>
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
Date: Thu, 24 Dec 2026 08:28:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: selftests: arm64: hand-rolled msr daifset instead of
  local_irq_disable()
- [Low] KVM: selftests: main() reaches into private vm->arch GIC fields
--

commit 5d92332548d95ec805a0871011cff6ec53e69f41
Author: Jia He <justin.he@arm.com>

KVM: selftests: arm64: Test nested GICv3 ELRSR/EISR/MISR emulation

This commit adds a new arm64 KVM selftest that exercises nested GICv3
ICH_ELRSR_EL2, ICH_EISR_EL2, and ICH_MISR_EL2 emulation across list
register states, including invalid entries with a pending EOI and HW=3D1
pINTID[9] encodings.

> diff --git a/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c b/tool=
s/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
> new file mode 100644
> index 0000000000000..fa1dea8018d2a
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
> @@ -0,0 +1,252 @@

[ ... ]

> +static void guest_code(void)
> +{

[ ... ]

> +	GUEST_ASSERT_EQ(get_current_el(), 2);
> +	asm volatile("msr daifset, #0x3" ::: "memory");

[Severity: Low]
Can this call local_irq_disable() from processor.h instead of
open-coding the inline assembly?  processor.h is already included and
defines local_irq_disable() with the same msr daifset instruction.

[ ... ]

> +int main(void)
> +{

[ ... ]

> +	test_disable_default_vgic();
> +	vm =3D vm_create(1);
> +	vm->arch.gic_fd =3D __vgic_v3_setup(vm, 1, NR_IRQS);
> +	TEST_ASSERT(vm->arch.gic_fd >=3D 0, "Failed to create VGICv3");
> +	vm->arch.has_gic =3D true;
> +	vcpu =3D vm_vcpu_add(vm, 0, guest_code);
> +	kvm_arch_vm_finalize_vcpus(vm);

[Severity: Low]
Could main() use the public vGIC and vCPU setup helpers instead of
calling internal __vgic_v3_setup() and mutating vm->arch.gic_fd and
vm->arch.has_gic?

Those vm->arch fields are internal default-vGIC bookkeeping managed by
lib/arm64/processor.c, so reaching into them couples this test to
library internals.  Configuring a vCPU via kvm_get_default_vcpu_target()
with KVM_ARM_VCPU_HAS_EL2 and aarch64_vcpu_add(), followed by
vgic_v3_setup() and closing the returned fd on teardown, avoids touching
private vm->arch state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224080832.2582=
690-1-justin.he@arm.com?part=3D2
