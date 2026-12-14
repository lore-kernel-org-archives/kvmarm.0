Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240992;
	b=f23c3F/wYBtAPWArkdSRV4GeoWqbyIfF0gTtxpXQA7qxj7iW4pLbyz0MappdahpDt13D
	 cvKpv0c1yv6Pgh6gmyiqOFgpqE08Xj6wADFfEYwUIjj9cji9UIeFkTTatScT+cRzaAG53
	 z7vvVlYZVBaG0ukjV4DZNf3aSDtfMlTtk2gm5YGdONwCI3bzuIpgH9iB1+ZBU/eyj2F3g
	 voRB9sH36k4HvjnZ//enSuAtlTMc84qeFi1ly1gsw8KsATSqoPWOV3ipZrfExWJxV0wB7
	 ztfC3DbUIhaGyu8CgV5TqjMDIDZkdG5W+1i8TP2yqHBUAp8MX4BW7ZmlCgeU3GlhIuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240992;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XLq91Zs/nnwpkHzQufu1V2k84Z74s/APdRL8BrFoMdA=;
	b=g810Q+l+/1ZOB4EVEYJBFzeudXAnpJphKc6BNRmS+eskELSrue6cHZS5sCXXVXjNzBiu
	 Gk/Kk1acJssSs49vsRstkGjyzHwlGDTe+EWPw7P4fDdSioeZLcSH5/g/aI667pp9hXrTK
	 85fHs9bDUYY2gJ1UihCwScR+UAMbRZI7UU6My6ZQKCa/+u3nYjhoVIVSarlIVPCWfBaud
	 EMFI1xMxla4U8GvNmuNDPjjR1/lEtUVQ5gqxxuYU42VxUmgLzCRYCeOQFSeyAfrdV36hp
	 HoOdNP2Pixwto4CGGCPEbUIaqYD8baQgpfXeCZ/el9tTr143PYeMIqDxJMi0vQRB7Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W36tak38;
	arc=none smtp.remote-ip=91.218.175.137
Received: from mta0.migadu.com (out-137.mta0.migadu.com [91.218.175.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745EB606A69F
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 09:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745EB606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W36tak38
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=A+Nmt/87X6Jk8oa2o69789OShuQj2YwxY9joHAmyr0s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240989; v=1; x=1797845789;
 b=W36tak38wl17l/9Wszgi6J43uKZ+XbHnuFwL/a+5t5fvv8XeLIrzGa0rdrigLxeg3faP62Hc
 nRzmdau3DtQmCPAP8ioE76hZTqg5pdGdbEh5qCGYqNcBOUkJ2VOTD8UNPyH9aMjqB/08kMFpYuA
 oztwO2KxNCDRAf7duMmLidLE=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1b90349797f5e813;
	Mon, 14 Dec 2026 09:36:28 +0000
X-Mizu-Trace-ID: 1b90349797f5e813
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	=?UTF-8?q?=C8=98tefania=20Ion?= <stefion@google.com>,
	Mihai Moldovanu <mmol@google.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 03/18] tools: arm-smccc: Add the pKVM memory sharing function IDs
Date: Mon, 14 Dec 2026 09:36:09 +0000
Message-ID: <20261214093625.3652669-4-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214093625.3652669-1-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The protected-VM selftests make the pKVM guest hypercalls, which the
tools copy of arm-smccc.h doesn't have.

Copy the function numbers and IDs of HYP_MEMINFO, MEM_SHARE and
MEM_UNSHARE rather than sync the whole header, since the kernel's
header uses UUID_INIT() and tools doesn't have linux/uuid.h.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tools/include/linux/arm-smccc.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/include/linux/arm-smccc.h b/tools/include/linux/arm-smccc.h
index 63ce9bebccd32..8c8f4ad639018 100644
--- a/tools/include/linux/arm-smccc.h
+++ b/tools/include/linux/arm-smccc.h
@@ -111,6 +111,10 @@
 /* KVM "vendor specific" services */
 #define ARM_SMCCC_KVM_FUNC_FEATURES		0
 #define ARM_SMCCC_KVM_FUNC_PTP			1
+/* Start of pKVM hypercall range */
+#define ARM_SMCCC_KVM_FUNC_HYP_MEMINFO		2
+#define ARM_SMCCC_KVM_FUNC_MEM_SHARE		3
+#define ARM_SMCCC_KVM_FUNC_MEM_UNSHARE		4
 #define ARM_SMCCC_KVM_FUNC_FEATURES_2		127
 #define ARM_SMCCC_KVM_NUM_FUNCS			128
 
@@ -133,6 +137,24 @@
 			   ARM_SMCCC_OWNER_VENDOR_HYP,			\
 			   ARM_SMCCC_KVM_FUNC_PTP)
 
+#define ARM_SMCCC_VENDOR_HYP_KVM_HYP_MEMINFO_FUNC_ID			\
+	ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL,				\
+			   ARM_SMCCC_SMC_64,				\
+			   ARM_SMCCC_OWNER_VENDOR_HYP,			\
+			   ARM_SMCCC_KVM_FUNC_HYP_MEMINFO)
+
+#define ARM_SMCCC_VENDOR_HYP_KVM_MEM_SHARE_FUNC_ID			\
+	ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL,				\
+			   ARM_SMCCC_SMC_64,				\
+			   ARM_SMCCC_OWNER_VENDOR_HYP,			\
+			   ARM_SMCCC_KVM_FUNC_MEM_SHARE)
+
+#define ARM_SMCCC_VENDOR_HYP_KVM_MEM_UNSHARE_FUNC_ID			\
+	ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL,				\
+			   ARM_SMCCC_SMC_64,				\
+			   ARM_SMCCC_OWNER_VENDOR_HYP,			\
+			   ARM_SMCCC_KVM_FUNC_MEM_UNSHARE)
+
 /* ptp_kvm counter type ID */
 #define KVM_PTP_VIRT_COUNTER			0
 #define KVM_PTP_PHYS_COUNTER			1
-- 
2.47.3

