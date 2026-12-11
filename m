Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995818;
	b=nxLJm9aqi/L9mHy/XDL2uGF6ANxuYHX67rnVDWk07C/wIhK5i7i1P9X3cidnHxPbdqGj
	 va9l93IqxJROw+9+Ghc8UvQ+17Yp0r3PC2tkbq1oo+5OAaOEZvhdKEszSV/OgMwtR2QGj
	 mgmFXS3TE7i7z5z5/BdTQ+PsBzY3lsDP3iZdLWodDOIlAeZcaxhYzTQTWErvbzR/SAToC
	 RUHNi5Wqao5RrTVQpOb2AMTT1gAwSwzDzwf8OYFzfazuhnjbCD1WWHQDyTlv+sWqDPxE7
	 6mou2DaHDHdGzw5Kd05NMkycQS6rAOmw3NmO1h6YYe2uWVlVuKWizVPJnApt7bDm6xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VaqbYtJJ5R6usgRDfVo97tI+/lO5sj+G38ZBJa9ylj8=;
	b=ZH/ncssV2hcR6m+TM11pp/oCkmPLsJ5E44WT/Wh8HCMBRM+cIgM/3pqB+oSvUO46wJMm
	 hOWMsfGt/Tw9vx0gcqA33TBiCMv5VeDVVLwtAThSLaTNVCf9fK9BnG/A8jtCNppWCNGwR
	 y8iLwU4f/V7Os17XJGqW3ZNpKfMqFU1Gy0N28TmzlHSMFEq0yFoKvhQh8Q+KnfpnqYUUT
	 2UHvV+H07DMFBdJizjBK+tjKgbSn0MNgT7hBYdRsLFCt+0vsFSNhkG5JPJsUiw4ntV6in
	 rJcowf52sC/UfG1lcF6ikilRgemlBoDOc5JX9AuQwoYzlUg2xnBVjnML55phWfri4eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJTCNnYL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E0A606A329;
	Fri, 11 Dec 2026 13:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJTCNnYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6711F0093B;
	Fri, 11 Dec 2026 13:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995818;
	bh=VaqbYtJJ5R6usgRDfVo97tI+/lO5sj+G38ZBJa9ylj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VJTCNnYLcQANQwwdNljVQ3/NAGmNkUX5TSQ84/8Ttga2x30DttU0g+jT18H+XN8aH
	 vs6ORr7jhQqrhnaaz8iYnzINqzqMNxSUOs6ZQMUWHcTOfXBPLPy2oVgXj8J/F8E/7Y
	 cWMwZusSNk32HMg4L7+SQZ+oYhog1PZR3y0q72tWG2hZVM6w02AtGUhptVSZSYpiCM
	 /vPPCmpc0AYWed1Ay/aaVa9woycFNDCb+J+s2+XaYj/mZWI6tMWfmstJXf5RjT8UNK
	 EfI9qJiQ1ewa++3XaC5pLRaT15iwS9Z/6Fy/xhax+fgO/b8YoLiQPqY2JwJQmQeO6H
	 CKocVfwIUwGEA==
Message-ID: <sashiko-outbox-263514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: arm64: selftests: Don't test invalid values for
 NV's view of ID_AA64DFR0_EL1.DoubleLock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261211131212.2774048-1-maz@kernel.org>
References: <20261211131212.2774048-1-maz@kernel.org>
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
Date: Fri, 11 Dec 2026 13:30:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/kvm: guest_code() still asserts dropped
  SYS_ID_DFR0_EL1 on EL2 VMs
- [Low] selftests/kvm: missing Fixes trailer for NV set_id_regs bug fix
--

commit bb7fbc4758d3eb6ba16f4c983f127b017e9f12a1
Author: Marc Zyngier <maz@kernel.org>

> KVM: arm64: selftests: Don't test invalid values for NV's view of ID_AA64=
DFR0_EL1.DoubleLock
>
> Since 49da9872a6a6f ("KVM: arm64: nv: Don't erroneously claim
> FEAT_DoubleLock for NV VMs"), we accept userspace claiming that
> FEAT_DoubleLock is implemented even if we don't support it with NV
> (and blindly ignore the invalid value write).
>
> As a result, set_id_regs fails at the very first hurdle, once more
> proving that *nobody* runs these tests for real.
>
> Nonetheless, and in anticipation of even more brokenness, let's
> create differenciated check-lists for EL1 and EL2, and exclude
> ID_AA64DFR0_EL1.DoubleLock from the EL2 list.
>
> Similarly, ID_DFR0_EL1 is dropped from the EL2 testing, as we are
> not in the parallel universe where AArch32 and NV actually coexist.
>
> Signed-off-by: Marc Zyngier <maz@kernel.org>

[Severity: Low]
This fixes a set_id_regs failure under nested virtualization.  Should this
include:

  Fixes: 49da9872a6a6 ("KVM: arm64: nv: Don't erroneously claim FEAT_Double=
Lock for NV VMs")
  Fixes: 2de21fb62387 ("KVM: arm64: selftests: Enable EL2 by default")

> diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/test=
ing/selftests/kvm/arm64/set_id_regs.c
> index 1d2cc25cb3f4c..2d153c8e251ed 100644
> --- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
> +++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c

[ ... ]

> @@ -248,6 +259,24 @@ static struct test_feature_reg test_regs[] =3D {
>  	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
>  };
> =20
> +static struct test_feature_reg test_regs_el2[] =3D {
> +	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1_nv),
> +	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
> +	TEST_REG(SYS_ID_AA64ISAR1_EL1, ftr_id_aa64isar1_el1),
> +	TEST_REG(SYS_ID_AA64ISAR2_EL1, ftr_id_aa64isar2_el1),
> +	TEST_REG(SYS_ID_AA64ISAR3_EL1, ftr_id_aa64isar3_el1),
> +	TEST_REG(SYS_ID_AA64PFR0_EL1, ftr_id_aa64pfr0_el1),
> +	TEST_REG(SYS_ID_AA64PFR1_EL1, ftr_id_aa64pfr1_el1),
> +	TEST_REG(SYS_ID_AA64MMFR0_EL1, ftr_id_aa64mmfr0_el1),
> +	TEST_REG(SYS_ID_AA64MMFR1_EL1, ftr_id_aa64mmfr1_el1),
> +	TEST_REG(SYS_ID_AA64MMFR2_EL1, ftr_id_aa64mmfr2_el1),
> +	TEST_REG(SYS_ID_AA64MMFR3_EL1, ftr_id_aa64mmfr3_el1),
> +	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
> +};
> +
> +static struct test_feature_reg *test_regs;
> +static int nregs;
> +
>  #define GUEST_REG_SYNC(id) GUEST_SYNC_ARGS(0, id, read_sysreg_s(id), 0, =
0);
> =20
>  static void guest_code(void)

[Severity: Medium]
Will dropping SYS_ID_DFR0_EL1 from test_regs_el2 cause test_guest_reg_read()
to fail on EL2 VMs?

With SYS_ID_DFR0_EL1 omitted from test_regs_el2, test_vm_ftr_id_regs() never
populates test_reg_vals[encoding_to_range_idx(SYS_ID_DFR0_EL1)], leaving it
at 0.  However, guest_code() still calls GUEST_REG_SYNC(SYS_ID_DFR0_EL1),
and test_guest_reg_read() still compares it against test_reg_vals[].

In arch/arm64/kvm/sys_regs.c, aa32_id_visibility() only hides
SYS_ID_DFR0_EL1 when !kvm_supports_32bit_el0(), and
read_sanitised_id_dfr0_el1() still populates it from the host register.

On a host supporting both EL2 and 32-bit EL0, the guest reads a non-zero
value and trips TEST_ASSERT_EQ() in test_guest_reg_read().  Skipping
registers absent from test_regs in test_guest_reg_read() (or skipping the
sync in guest_code() for EL2 VMs) would avoid the failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211131212.2774=
048-1-maz@kernel.org?part=3D1
