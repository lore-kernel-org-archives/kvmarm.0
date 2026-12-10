Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914472;
	b=t7OjpmqpYFDDqblOzu9nTFmojNNxX296/ZuijAHZfkjdFsruS955gtTQBv7JZQFR3xKP
	 WPjL8+auWAWXY6MEqp+SC/3MacNhoLaJ19E4Fijf2B7mCmNS2Q42SMJPIHvh094cp6IVr
	 l7fnApSw5lt6WRpRoQk8PycTLLChxtYMGQS4OrJOGXMnxo0D6pzuTFXmLEkT/dvItb9B6
	 XON0Wn4S37mdVJDj/1Fm/NuOPw+dnNY3q/6z7xsJvPMvvB0sFTa9nrthd6WfPBPyZTxBg
	 ClRmIJo467SIZclOu4aX+RX3FfCF5UIZaehceJvO5S/FcCf1QC72TC+g+DGVoRrji/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C0TMZEbdknNUABKQxrue7dOp3ruvZYvU3pkAa8VkoRc=;
	b=SCMy1KUMGdeFZqrLhxIk/YKHhJwIODGaShMWtU6K8Tg27sX1IMEIBuRokhEEakmrcrUC
	 b1UqlLONmVxXOSgFUAmqhb7/RY/0TZqxXXUG59msN70JHhBAL+dVlLRh4pVomKr/7sLku
	 HKJbFYOQxFtlglYn6rC/tf7pNB7sjAiHohwFNa5/jFc+50LupD/Q0y2vbpUNbTMdD3K+/
	 Y8ONO93z526lF8tg7PEW8Ikw4SZVATTl3IzB36K+/keqWB+fVV1xO1tQ9rwdulyU2Ql3K
	 NCNzVHKg38LgtcWKA0Ts3kUydqzPAoWNx40FgXvC2JB+HaNbCvOm3ComWJg4jDOiSNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAfavhVp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94972606A334;
	Thu, 10 Dec 2026 14:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAfavhVp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF76D1F0092B;
	Thu, 10 Dec 2026 14:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914472;
	bh=C0TMZEbdknNUABKQxrue7dOp3ruvZYvU3pkAa8VkoRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dAfavhVp0GJEE/q9hoITqNK66CPhaqo28xIbTJW1Qj9IzYAIRNWR42mMSeaUkLh5i
	 CDJZzPo8dB/Lg5vQ9L8dHigMO9RB1yRLQ4VCnIUsBasJ6Tm/1YI90bEw3d/N0rcS1b
	 UsQa6OkW2r5/9B8wRiD/+zEfFaC13vpv8kODi+tVht4gt8JMluAsCwelOPcqsjsmTr
	 vIjP1aXxIMeNxzJOVQZg6sD+tOnicK1Ujit5gD5Grmz/TSW/Us6CbI8B8TDqdtsPjA
	 J5iTkBHWlrbMn13dSmcUc8/B/4s+kyzh8+tZoAqsYb8XruKHlSMb+KrIwQSP/6YjYA
	 mrctafkI/KF8g==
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
	Sven Schnelle <svens@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/4] arm64: kvm: save and restore ACCDATA_EL1 if used by host
Date: Thu, 10 Dec 2026 15:54:03 +0100
Message-ID: <20261210145406.2786343-2-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210145406.2786343-1-arnd@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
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

On machines running KVM guests, KVM already handles saving and restoring
ACCDATA now. If the same process uses SVA itself, the context is restored
upon guest access.  This only really makes sense if the host device using
SVA is attached to the same SMMU using a single stage translation, and
another device is assigned to the guest VMID for stage2 so it can use
the stage1 translation inside of the guest using ACCDATA as PASID.

Assume that the host context needs to be saved and restored whenever
the kernel, the hardware and the guest support the feature, regardless
of whether the thread has actually enabled it.  This assumes it is
cheaper to access the register unconditionally than to check for
'current->thread.sctlr_user & SCTLR_EL1_EnAS0'.

If the guest does not have LS64_ACCDATA enabled in its ID_AA64ISAR1_EL1
but the host uses it, saving the context can be skipped because
fine-grained traps will prevent the guest from accessing the host
registers.

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..ff9d6019d26d 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -143,8 +143,13 @@ static inline bool ctxt_has_accdata(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
 
-	/* The host never uses ACCDATA_EL1 */
-	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) || !ctxt_is_guest(ctxt))
+	/* The hardware does not support ACCDATA_EL1 */
+	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA))
+		return false;
+
+	/* Host context is unused without CONFIG_ARM64_LS64_ACCDATA */
+	if (!IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA) &&
+	    !ctxt_is_guest(ctxt))
 		return false;
 
 	vcpu = ctxt_to_vcpu(ctxt);
-- 
2.53.0

