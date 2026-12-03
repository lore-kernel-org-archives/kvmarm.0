Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291838;
	b=Y1kPq4ihQyn+pqI6VU48+i/2R0ohIBtGZ9w763ivJ0d9UPAEpHLxZywPwDueR8VF+Ns6
	 D2RYDdzWS1JwoMdDHE3HpK/CKbvRKHS/nHXo0SeitYFLIwE0QH1KKpjS/YQ5raul0/5gs
	 JQE/RkoJELdC4cmPrOdJqGZ5AF3uKBOyRAhcQnckpCk0MfXWR2mYdbqVPnyQaRMgyGO9x
	 oeVNxQ/XHM665kFY5mIFsWGcSjSNVQdUcPDHZ4FITHk8qRLvxsjSiZjcxtEFSbr74Mjqg
	 cK8YTBNbAgsEedr1+hdrc6dicPFHCfej6HZdRunQ3hwfzSjpVkFzQx8uTKd9MoY0eYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ypJZoOu8wLlZ+rpWzs0vN1erMiXaYKsPQJN/kY2HRH4=;
	b=mX/B6KkSEQ9+ZefvmxDrY/Hvg6K9xpSBH8jDoU4aXYRAmYm7PWONROITKSwhmaF25qOe
	 GaGqD/iefmwsAAH3Y8jfezHrJwMdB1J7vNteml2rTSUxRZiGbtyaotGlT6RVqZYZW76Xs
	 C3egbY98Bqgkte7htRIl5bDq5FOL/pFxELFimTJKY/YljHMC+P4QdGA+lCPObeUIp+5s0
	 3sRfQ0CZELaGSQFOEyrGu6FxvV27GPjqYAij3qG/asF7+lc7KIr4Tak3+i6Fjovu62pkO
	 ByBT0P+GgB+luS2apuS3M+3X2ZiU4FEUfy/1G5+nW6VndMa9g9zLCh9ytX7Dkg3p5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q01vjFCB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D86606A322;
	Thu,  3 Dec 2026 09:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q01vjFCB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0251F00893;
	Thu,  3 Dec 2026 09:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291838;
	bh=ypJZoOu8wLlZ+rpWzs0vN1erMiXaYKsPQJN/kY2HRH4=;
	h=From:To:Cc:Subject:Date;
	b=Q01vjFCBm038CV1CGceu4sytRs5qrUe5nWWaEtV27t3MVC6qKJOEKiz4lkFbLCg2Q
	 2xKaUULPVM54eMt2WFEINpxnWK9bwO7Wrb1OurD2N/rM5o0tJbecAjtf6V8WXkTl1p
	 S8sWpJKg6GAII/+p+13UO+RzVreKjduEG/CO5UIiGEtHzuB+yPLnF1HhB6AFgwIVQu
	 Wy/mEUoxROWidI0Rm3MZ0Q6sOC09Xkkdjn/LfahXEhTqu7YvEgRiEKWmj7ZaiwIYKc
	 cLfkmJeHmQCXCtjNYJvmS3msHgVj74/0YaLaefkqLMVqpenoQ0yUUyhZ0vqCR4j/VH
	 Sc8uXEAYv7rFg==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>,
	rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <sven@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] st64bv0 support in iommu-sva
Date: Thu,  3 Dec 2026 10:56:59 +0100
Message-ID: <20261203095703.655796-1-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Arnd Bergmann <arnd@arndb.de>

This is an updated set of patches to enable ls64_accdata with the
st64bv0 instruction in Linux, based on additional review from
Catalin and remaining sashiko-bot replies.

The only remaining issue I'm aware of is the error code reported
by the signal handler. I used a hardcoded '0' here instead of
reporting reporting the esr value, which is consistent with
most other trap handlers. If we determine that reporting esr
is both safe to do here and desired, a follow-up patch can
change this for all the traps that have the same behavior.

Changes since v2:

 - split out kvm context save/restore change
 - turn off fine grained traps for ACCDATA_EL1
 - fix thread switch by moving ACCDATA_EL1 access to __switch_to
 - report invalid access consistently as SIGBUS when
   ls64_accdata is supported by CPU

Changes since v1:

 - fix SCTLR_USER_MASK and reset feature on fork/exec
 - add a testcase for the HWCAP
 - fix compilation with old assembler version
 - enable HCRX_EL2_EnAS0 when booting in EL2
 - restore ACCDATA_EL1 in cpu_resume
 - context-switch host ACCDATA when entering KVM guest

     Arnd


Arnd Bergmann (4):
  arm64: kvm: save and restore ACCDATA_EL1 if used by host
  arm64: dynamically enable st64bv0 for SVA
  arm64: add HWCAP3_LS64_ACCDATA
  kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA

 Documentation/arch/arm64/elf_hwcaps.rst    | 11 ++++
 arch/arm64/Kconfig                         | 13 +++++
 arch/arm64/include/asm/cpufeature.h        |  5 ++
 arch/arm64/include/asm/el2_setup.h         | 12 +++++
 arch/arm64/include/asm/exception.h         |  1 +
 arch/arm64/include/asm/processor.h         |  2 +-
 arch/arm64/include/asm/sysreg.h            |  2 -
 arch/arm64/include/uapi/asm/hwcap.h        |  1 +
 arch/arm64/kernel/cpufeature.c             |  1 +
 arch/arm64/kernel/cpuinfo.c                |  1 +
 arch/arm64/kernel/entry-common.c           | 11 ++++
 arch/arm64/kernel/process.c                | 42 +++++++++++++++
 arch/arm64/kernel/suspend.c                | 19 +++++++
 arch/arm64/kernel/traps.c                  | 63 ++++++++++++++++++++++
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h |  8 ++-
 arch/arm64/tools/sysreg                    |  5 ++
 tools/testing/selftests/arm64/abi/hwcap.c  | 50 +++++++++++++++++
 17 files changed, 242 insertions(+), 5 deletions(-)

-- 
2.53.0

Cc: apais@microsoft.com
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>
Cc: hargar@linux.microsoft.com
Cc: Joey Gouly <joey.gouly@arm.com>
Cc: Marc Zyngier <maz@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Navneet Singh <navneetsingh@microsoft.com>
Cc: Oliver Upton <oupton@kernel.org>
Cc: rlmenge@gmail.com
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Sven Schnelle <sven@linux.ibm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Yicong Yang <yangyicong@hisilicon.com>
Cc: Zenghui Yu <yuzenghui@huawei.com>
Cc: Zhou Wang <wangzhou1@hisilicon.com>
Cc: kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org

