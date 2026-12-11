Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014868;
	b=1ORIF1BjV9oFdKhO0JHgCHesUF5dR8qyMv+6rAr+Z3GcbnaHhuzHoYnac2Yh8cDNKWr2
	 Wwn4qHYJTQjvF88uL3kr5v73IGWg8iY52SbCj/pmJRb5ykxT1zzjxZxskC8hVlHDJKba3
	 QVNNP3mInpJUj+s4pnC8O9vE3za0+OfhjdXx3keRXJVmiS18E2mSakAxRovQnv5syWdYb
	 jPfVCpUqb49ZH9SDyxXLCM/A3suaIPBQ+8iwddCQeb2pgVsIo57XPLw95YgDln2SBynMj
	 IQTIZHCOOhy9ckfrOtIfKIwN99oYTZF0RPYkZfP0SpU5iVY7//SuPAjV3Exx87+DbEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=czPO/UbFCCmsrQg+GzUv6tcj5QHz6QCsybdjkiS70cE=;
	b=tI727dJ+Wvvv+D2KmNuCH1AIs3RamnMbOJjc7IjfMxL/+MTaZ1Wh9SPRC6ZzcCVBbcqT
	 nU9ejFN5i29wKDBQ1oKPjwgB0cvMPh7beLPSb9jtA2UL4m+E2IaletqGQV9nWrPgZcqoB
	 RmD9luYMuKO59L1M1/KS+Ez5ZxfHe2Gus0lQxQvq6D+5XBisasmMzduodt/vCaXMuKSYO
	 0pJq9n2MXbpZHpyI7ILhPbWLEf1XW9CHlGWp9zPt6j7nGiOhgnG2MdfCfOf7R4Avf2Q8K
	 FFBLZWD9YKfrAfWA5ozLe8I4neL8psXji+TNrixWoXTpCZEjTLxTzuunpx5tEnKIiyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFs97GH2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10F8606A31A;
	Fri, 11 Dec 2026 18:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFs97GH2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417FC1F01563;
	Fri, 11 Dec 2026 18:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014868;
	bh=czPO/UbFCCmsrQg+GzUv6tcj5QHz6QCsybdjkiS70cE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LFs97GH2ERfauF/f0ejZz7iVAN2j3ffbg+vMcAaPnPIyvGVYvqKjHr9P2EeDz/J7E
	 wJm5GfUZGUo3mNlsS+upRiNW9mljskr/dHqEmEInJiCvwTd3OkQBiaqn4zsWtWW8MK
	 uUVl3aNbmxOpbHX8ZuWxCWC6EEJd96T8SWoEHXVykWMhfU1VBGFcrCLWV+UtBhp8Sf
	 kbiVgHYd2FfUpEGhVQl4Aj3Zt1i/i0szO91ObPqQBiXqz+q/h9CmIOch+/nPDGHZgj
	 FN5AWsP3CArzaUXp2sJsApm2f6Qt2pfuWLyVI6TI0ep1+EHvP8GgxeBBlX85L/zmgY
	 cS0lWKyb9cCqQ==
Message-ID: <sashiko-outbox-264320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 01/31] arm64: cpufeature: Add cpucap for HPMN0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-2-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-2-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:47:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: undisclosed guest ID_AA64DFR0_EL1.HPMN0 and UAPI
  mask change
--

commit 9109bb97d9c123bf2641f8877ef069410763a047
Author: Colton Lewis <coltonlewis@google.com>

> arm64: cpufeature: Add cpucap for HPMN0
>
> Add a capability for FEAT_HPMN0, whether MDCR_EL2.HPMN can specify 0
> counters reserved for the guest.
>
> This required changing HPMN0 to an UnsignedEnum in tools/sysreg
> because otherwise not all the appropriate macros are generated to add
> it to arm64_cpu_capabilities_arm64_features.
>
> Acked-by: Mark Rutland <mark.rutland@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Tested-by: James Clark <james.clark@linaro.org>
> Signed-off-by: Colton Lewis <coltonlewis@google.com>

[Severity: Low]
Should the commit message mention the KVM guest-visible ABI and UAPI
changes in arch/arm64/kvm/sys_regs.c?

Adding ID_AA64DFR0_EL1_HPMN0_SHIFT to ftr_id_aa64dfr0[] while only
clearing HPMN0 in sanitise_id_aa64dfr0_el1() when !kvm_vcpu_has_pmu(vcpu)
exposes HPMN0 by default to PMU-enabled guests on FEAT_HPMN0 hosts.  This
affects live migration to non-HPMN0 hosts unless userspace clears it.

Adding ID_AA64DFR0_EL1_HPMN0_MASK to sys_reg_descs[] also expands the
writable mask returned by KVM_ARM_GET_REG_WRITABLE_MASKS and accepted by
KVM_SET_ONE_REG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D1
