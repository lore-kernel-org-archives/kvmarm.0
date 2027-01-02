Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871501;
	b=FnLIgMawkvVr/WhSUsumZW38Q8eUy7TuaGur9q4fLItahLSi8PFmSFK2kM0hTBs387qw
	 UajQIVP4KOxOh4EPLEJCKR0e4Q/OiDLNvZr/xC/eNkw5kKnOcC8Uocfw0XeXFl7LRm45Y
	 iZ2Zwdz8DUdwufFKOATUmlmAyQQf0V9krigOQ9WEoHYv2FZmw+NP9ees4uXFmiFW1Nbeb
	 /GOV9Y3NGt87u8JcX4b3eGd1qL6hsKCmeFP3qGCUfQk0oleMP8B7EMgDOAg3NO4Rn5lKX
	 tYYCtSaZyYBsuSIpBnaZoSe9D0k2yozaqWimFR5HvEToBJYvSAF8i9v3jhDGccBVRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
	b=CdVQa/eRaklwflnN3QcRiPemtuTclzVcxt+ChxvFxyOR9HTBu4U3j4NBwfVIIdbibAAU
	 NAva4TkP33zIkRQwZAjKfs5ZbKdIgmYUMLHToDGrjvVxH+08m9CJ4NYV2OD0eUA0FGVWx
	 e3xoGpUq06r7aDW5XhyZD0RbnyY+AXLxhnXgRp2AlD9yf2ftlqgzeXgmNJKA8v7Nf4jJY
	 l4ezsZLiKMAFEunVI+ouPrhJQQV57Jsu36X1d6kMSVK6Yka4gwOD2gHhK/8Hn7Z0MEkD+
	 1MdOVabds4jTCeFBiLyGF0QqJYJKycEO/Cjl/pYHpLnPaLR02T7X0UJkL3/hFMRnVFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q51R72wg;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95230606A683
	for <kvmarm@lists.linux.dev>; Sat,  2 Jan 2027 06:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95230606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q51R72wg
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so5489319f8f.1
        for <kvmarm@lists.linux.dev>; Fri, 01 Jan 2027 22:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871500; x=1799476300; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=q51R72wggbZQ3K1S+3fc/2jxctdmvDTBYLBoRXrUPO8TClbeoVCKr2xscudgMSdUXV
         yuS9qRIiVyrFIjqLd1slhzYkbT/l736ggYlpoKGvYnlAxpMyEAozPDiUIJcMXWfbmuKt
         rd7Aw1OJQ68XYRdCB8cgVcp94FQUfvebVOaUVBt/410DZWuzhbNzjFJ99eBuIprXru8K
         KMYgnTP56Gxaso3yRboOjZs0ojQlVVZv+zxl1qy+eQxriw7ykONBzExcUoU0c23OU/QH
         BmDGf0igNmSRNMni6JbJFvJgJBzCV0ZJIE61EH4jJm2nXWo5uHUB30Mwx7SmAvjU+Oik
         x0tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871500; x=1799476300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=hNG8c4WbQS4h7OsEBxqSA+9uEH+sy5SS8MsU4fXkc5uvTV7kooDkbLrKlklJ8+NeVA
         HWaOyLRhO1X5f9ChhqnKjTdpQPbGrOUt9DswF1s73Wd3WUf0hBbxaSgjRiCn1hruJf84
         aFnW2mz14JxZEP3IAK8HM5KI098jdJXn65XW9SVYjqja7BSV8ozdSKtwqn7kVR/vJTh1
         wspnWHcP8YLCbZmVBql24ZRpE0w7fd2MSU26mOdDOixtcBhp483oTKdbGOg9uTzkQ2jb
         k8rU6YOM2VSS+sbYba/ETEHwL025p9P8+5OJzOyRJNRTQ8X0vgS82zqd9JA/sCnRjMl6
         xsDg==
X-Forwarded-Encrypted: i=1; AL+hErHxy0JNshK0XBkyl8KeVgz0vKPcmCqLRfBvQZUDhZOuXuLe5Z5laZbzBnlwHqx/kPjFz52z/0k=@lists.linux.dev
X-Gm-Message-State: AB4q+uGB76T1ybvsg+SUu5UK67B86pmZMvcx+bO8CmxutEmpmG+CG5il
	Gj3uVcc/GMHA1gqaEHD3CtBGEgaGU4IgEy7m6MyAvMw84BcZMFaFvNuC
X-Gm-Gg: AZFdTZeFKj6IMiyI+sdKiR2iDeXrhbFkHDgHpTFYmtnaGyHZJ3ImaiHLN2YFUMoqNnJ
	PzFSAnFOtXMLbkPMAuAMVTJEM5KnWmm22XY5hgqFuDr1+weEUP4FFwNvUYggOlJZslKFiHQmzPr
	zdDHsQjfNJG2wFKEBZSuDafa4c1Gcd+1N3WU+TC8FfPIEmMVnCPDSeHh7EEEm2zFInslXlaUhwq
	67c1Zx6OUjA6MiTLERLU5vkI1OfmvrTObSc1TCiciU/hvdZJLihYotmCKIV1XB9QiTRA+T5616O
	8n4hMlD47IuDoDlM5NsMyzZj1p+RIB8SMPFABgE7IlKA11LK6JSjMIEgsMRvdOQSO/8PB7RlBgD
	zbT5Aiak0xvduajj7wt5LMSAQFUGcR6vCylT6KeE2GYjT6O4nFgR+8NG6GsSC1/AfQGdRsxSsF0
	qGRw+MXKfGanSSxYjAoG74q9Fg2ZRoWtp6mb831cjYMJ05tupLhMwO1Uk0fyaB+dDOPwkvfUaen
	a9Kz6jnxX/CNrmdlCgPuIGS4BYDQO64j/go6ks+O5cjh6/lubTYYxbR3rqj+QqUgDS8BUjWXU3/
	ti5zpKtREMtbfGT2XyQSaNe1GDelgBmIq/N0RD/czlFuyTjAdcCigsXYMdoghWFCUpbfZKf2TCK
	NskqdyWkU5K+74A==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr49081147f8f.3.1798871499844;
        Fri, 01 Jan 2027 22:31:39 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm68992526f8f.48.2027.01.01.22.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:38 -0800 (PST)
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
Subject: Re: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 11:31:28 +0500
Message-ID: <20270102063128.319905-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292595@kernel.org>
References: <sashiko-outbox-292595@kernel.org>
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

In the pKVM guest configuration HCR_EL2.TGE is 0, and then an EL0 access
that CNTKCTL_EL1.EL0VTEN denies traps to EL1, not to EL2, so the host is
never asked to emulate it. Arm ARM DDI 0487 N.a, CNTV_CTL_EL0 (D24.10.25),
MRS access, PDF page 11692: for an access from EL0 the EL0VTEN == '0'
check comes first and calls AArch64_SystemAccessTraptoEL1orEL2(0x18). That
helper takes the trap to EL1, or to EL2 only if HCR_EL2.TGE is 1
(page 16414), which is not the case for these guests. The
CNTHCTL_EL2.EL1TVT check is the following "elsif". CNTV_CVAL_EL0
(page 11696) and CNTV_TVAL_EL0 (page 11700) have the same order, and the
EL1TVT description says the trap to EL2 applies "unless they are trapped
by CNTKCTL_EL1.EL0VTEN" (D24.10.2, pages 11584 and 11592).

D1.4.5.6 (rule RZFGJP) is consistent: a configurable trap routed to EL1
(or to EL2 when HCR_EL2.TGE is 1) is priority 22 (page 7400), ahead of
a CNTHCTL_EL2 trap to EL2 at priority 26 (page 7401).
