Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871477;
	b=cZ4N8r06/dh26sLy3KCFNzMBerim1qYfQpa9s/k9HJQBp9YebWHAhPLJDawjeh4pc/cG
	 sdjuTt/Tsix+PFvNCRF5MynzsMJiLddcSRx212qYPCnoYDfCsHNewdapju5npQGJxQ6hS
	 tY6WxUJ1bPsWJsRUJEQZF0oaE1MR7diZXrRqeNAOS51ExvDoW0Eec8CyF6Kfwbbm0yycf
	 2Bec3/j6HZB8P6t64CfL+++brsvvFCnvqIN/vHqMmroBt9xeTwWQyqQmCrl7QIyBQKNUW
	 HsvU9SXzQ0mEzJulroM55stt5oEjGOPlPwNxE7eXMelNKROnXOqJ1pTvSY5FHhN+mzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
	b=15eU5LWuw7WdDQpuNqdptxyvQ5CUiQmmba06TMD/TxPQCjW3rI4XIjLppYtG6dPjXjGU
	 fiK24JXkf30c9rX7ZFK/xxZTL8nNQGUBFFi+YWQidiJYbBeH7KM2fArVceIu7jm3NRKYN
	 8FSDXa1Rhun/u/FQqFTSdVO2OpHmHwFbFaPu8mCmq0S2Oy2hwuEkxgl3k1SLBWz4MJ8U2
	 FtL6nLScuZjHoaf9xecTL1xMK65ZvsFla9mujfuffsKr4j7ZHpu0FgEWIlatukyiX77Xj
	 Rxg5Un5APF7xz1WhURkYTxLeP/c9cYXQ+7WwWd8FTjTbUHv05Qk32n54tYA4UMZD3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWAfdeyC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94877606A31F
	for <kvmarm@lists.linux.dev>; Sat,  2 Jan 2027 06:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94877606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWAfdeyC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so37651135e9.1
        for <kvmarm@lists.linux.dev>; Fri, 01 Jan 2027 22:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871475; x=1799476275; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
        b=ZWAfdeyCAkPmL/9QtP8tL0lhYxI6wTSSd3fn3MjNptMIltmIkJQlG3Il6QGrr32wVu
         t43lYSqeFvPjtlxBhw5cHfMDDogqAMkCDCJyXajBJVKJGz5FfKvUR2AVbgLNDmxcgGFX
         DtRsGmQMdWtQy8Zkc0UkCK68kFf/nxM40cyLUgmYLQS2yhzA4IN26CSm7/kH4tLOFi/c
         Z/2VHrv1ziXrFel5/kGhjylWb0skToIqbahlBKO27MUL09IjzTCcKapzHYILbkZk6wnG
         deu/Kn/2cy5beN2mPTw+sx9pfpmOZe21PilsgiBmcjx0uO7XkXoyeLskJ+BajsM92D+K
         vszQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871475; x=1799476275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
        b=m9Xs1Oc/v4x0Mnog34IYqNfgGpHBNsAcmJFIe0nDo2k1kDIEv6Uv4Sd9zJ0WtIbJhr
         EJ2tO10GmcLGNRZ6BV/T9Hjd+VgorWScDlsAOfoPCnoKjnM2RsqPKk2+ZIOSht19SrCe
         GSNnBFM/ygmHDzjOt8denTVUjHRc4oekZknQ55jYMi863wnZBGOpvthPVANYJS/EIB3c
         dkrJYdFC2ovl08wneWZayurELugAIFl9aLg1bf5hOw7d+6AqwPeARackZsFfQYVEe7tZ
         palMdAAOcTH9fFFVqBbhAmeLp8BpmiwOyqHxxuXfL3UggoWzWKRTBV9gWsxHu4u2L38m
         Z5cw==
X-Forwarded-Encrypted: i=1; AL+hErFOAIbF0/RXqthhPKyChoeayouIbOUKBIht3PsVeTB/lbDkqH3wzIGLQTS+97XLWegrIerjEsg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHMpG8YlgqRmcefOjMETvtDnB+qiSaL+0b+PRxE+VU23WjjrhHa
	cJSBcwYccKG27Lqo5sUXaMXkjJCRulXJKNep0V9SQ/N/llF2zgwUiFtB
X-Gm-Gg: AZFdTZeGv+Hc3X4o/lU1ZbV/lhJu160r2huJynAyXTrEesPFsET4QEjA2gabUDrYaSb
	1mEvlnd5awisQS5DC1N89STDPNW98qrDLnbh+ND9QvPcWjchPt4mUcmYP0oUk7cKN8lbJ5c6RNy
	a60FiSmjvjy6iI8rFBKasOFnJ/FoZPJXPV4L+uvWb7wxMG9SWm7NeJ+LKPaxz5VS1vI1ztkHq1Y
	TEZb/b0P9z7L7ZTCAuFHkJ3If8uDfNuh+gMtMGNw5huDc/jQ5l43xZH0heSBiJ59rvEgqeDYK+m
	wHqcTv64CWPu/UvmCoo1nVJn8sCgc88UCW6QTrStM1aU6lsaaJk/l6hz2MImUtwsV1HZTa49aZZ
	s/0GdFpNfRuId8KU4dIt0vJCWajmv0GQ251MYNXtNjxPBQPFJaWRRImnY3UlAM0z08OmW29hZIO
	QiPMpdkYy6RPh+pfhbdpzBPfoEGsMPnbIRGPpkOFS3RAjpgBIRg0+rLTqkY5prFNq7O2zxZ8vfN
	dbuwEq18CUeyp55rP1Vi/0+p2IkZ1viJ85AQEyNfjH4aXqryHUsI5v1mfyHhxJXLCO/YS/jQcm5
	eQ8QHBkkcR5zsCHkt4YUCZ92NntC7R9GPS3hmEQC6krwH5iETxwzi6L8AQLeMKRFK3Czw5ImNSp
	tHNB33zKHrAn4Rw==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr320424285e9.11.1798871474823;
        Fri, 01 Jan 2027 22:31:14 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm772090545e9.5.2027.01.01.22.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:14 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: sashiko-bot@kernel.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	haseeb.ashraf@siemens.com,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 2/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Sat,  2 Jan 2027 11:31:05 +0500
Message-ID: <20270102063105.319632-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292613@kernel.org>
References: <sashiko-outbox-292613@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The repeated offset read, the trap comment and Kconfig wording and the
addition wrap will be fixed in v4. On the other three:

> Does CNTHCTL_EL2.EL1TVT trap an EL0 vtimer access ahead of EL1?

No, with HCR_EL2.TGE == 0, as for KVM guests. Arm ARM DDI 0487 N.a,
CNTV_CTL_EL0 (D24.10.25), MRS access, PDF page 11692:

  elsif EffectivelyAtEL0NotInHost() then
      if CNTKCTL_EL1().EL0VTEN == '0' then
          AArch64_SystemAccessTraptoEL1orEL2(0x18);
      elsif EL2Enabled() && IsFeatureImplemented(FEAT_ECV) &&
            CNTHCTL_EL2().EL1TVT == '1' then      (wrapped here)
          AArch64_SystemAccessTrap(EL2, 0x18);

CNTV_CVAL_EL0 (page 11696) and CNTV_TVAL_EL0 (page 11700) check them in
the same order, and the EL1TVT description says the registers are
trapped to EL2 "unless they are trapped by CNTKCTL_EL1.EL0VTEN"
(CNTHCTL_EL2, D24.10.2, pages 11584 and 11592). The trap helper sends
the EL0 trap to EL1, or to EL2 only if HCR_EL2.TGE is 1 (page 16414).
The exception priorities agree (D1.4.5.6, rule RZFGJP): a configurable
trap routed to EL1 (or to EL2 when HCR_EL2.TGE is 1) is priority 22
(page 7400), and a CNTHCTL_EL2 trap to EL2 is priority 26 (page 7401,
"CNTHCTL_EL2: Any setting").

> Does CNTHCTL_EL2.EL1TVT trap unhandled AArch32 CNTV_* on AC04?

The architecture does trap them (D24.10.2, page 11584): "In AArch32
state, MRC and MCR accesses to the following registers are trapped to
EL2 ...: CNTV_CTL, CNTV_CVAL, CNTV_TVAL". But the capability only
matches AmpereOne (MIDR_AMPERE1A r0p0). On that CPU (MIDR_EL1
0xc00fac40) ID_AA64PFR0_EL1 reads 0x0001000000110011, so EL0 and EL1
are both 0b0001: "EL0 can be executed in AArch64 state only" (D24.2.94,
page 9536). There are no AArch32 guests or compat tasks on these CPUs
whose accesses could be trapped.

> Are EL1TVT/EL1TVCT RES0 or inactive with HCR_EL2.E2H == 0 or
> ID_AA64MMFR0_EL1.ECV == 0?

Both fields are defined in both layouts of CNTHCTL_EL2, the E2H1
variant (page 11581) and the E2H0 variant (page 11589): "EL1TVT, bit
[13] When FEAT_ECV is implemented: ..." and "EL1TVCT, bit [14] When
FEAT_ECV is implemented: ..." (pages 11583 to 11584 and 11591 to
11592). So nVHE (E2H == 0) is covered. They do need FEAT_ECV, which
AmpereOne implements, and the control "applies regardless of the value
of the CNTHCTL_EL2.ECV bit" (page 11584).
