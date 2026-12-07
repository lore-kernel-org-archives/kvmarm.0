Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653959;
	b=WEgrV+9gZS3h4OOgobnRikr/3bRsHTnHWMMk0olr3hSfmUCXJCT+lIYh5PNhPNRwaHiS
	 vJpz26VbTR1UIrkxHYR29sLWCQ1TMfdcgvo55j9Mzsmcbw1YF3pagz9ycT8/TgsWv4EhB
	 xq4YMkb0hwxxBVdY0ye4AsPkSdJKpEUxuBYzZb07mKBXu6jjK/q3z4LJ/ltMR8l6OjKmF
	 XPQ8voOe9LTMnqGYfrHI03X5J7J8t+6srL6A8hH473gd0x/R2cgnbrSA+ocvXdEZmgllL
	 /Jv1WBcPequgpfktMnFt2fLTnJX2nwhNdFJUXGSdqjODukHJO0+/gm7cc/2otL5DN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
	b=hD4dTAo59Pqxtcph8ScMtHJLytmuDN6m/haUynWYz4ooBxmejWjRmRkMUN+ay21aQp+g
	 EMP34WRwcw9Lu27h//CuXrbwUX27Ixom4/xYb/ftRCKVRuoXX3DbnBPugylqEpUH8KcRi
	 Lw+zODX36UaiU9yL+cqSa07ugquY1qXTFGMzq28Mg/qlIi8qZBteZmUYIOmZxrv4m235f
	 +WftXcL1g72EpEStfXUWvTpvmKQsqiIpIGCbRqudRIY2XGRbGQ1vdUdtBh1Seb7wCdj4Q
	 yE8Mgebo8KPgaMGjf4U+apsxfGYKbeqQz5ihdkU67j35p0PKbRWuCYNka3FUH8CfO/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCs6aBH0;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFA9606A321
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 14:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFA9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCs6aBH0
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1776528b3a.3
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 06:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653958; x=1797258758; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=uCs6aBH0X7mvPs01dv1QTzNfjheFho9DOVp4Ja/66A2giIJJECZvqz52Lc/SbbwNbH
         FGdMe8cdN9BLAkvE32189G1eVlpjtmJ5Ir8DtngCniEhBEDaUdoQcSmMKHAIJRXulP7K
         n/9jWzySy9j5kYIFMqUFMj/FsM8OR99xVDycu3Fm0pu5UR0UZOPIhpLNcLaN80Bl3SN6
         ZlGl7rN6elt2gS4FvsV62vYfriMR6QFRODNnF9RkQN25SNl5M22vNDEOTuwBJ3OorPSF
         K8F6rB/tijRI5M8KILWp5DwrjmVICrSfJ4OLdVuz8nY9z+KOFaXS1mclx08rX7sdo8dM
         YddQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653958; x=1797258758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=W8hB2qHNdeKccSoV9sOzitdFMf6KBxtxetqZyb+UJLFLpNbji+ZusAE/o7Ua+QPF4O
         FwvDgwBWHqFg59dTFlnW2y42aEvMsMq7yj1OaUBp5HC9nq3TS7qRKPV1alyX5a2mMEIU
         PsLcfvY6JU36T4oK4uGHzgsAskQL1QYFb4ljCViJJ7CjAgcoZFsZ9fm/914YMsHmEIqM
         rZYuKQC2HQDPTDuv+baumKJZFBfjNOHjzElIrBiAZJuLzlav4JG3Z7A6WM/CUFJ6wbVr
         Eg7EXoVMgwG0nVQz2oqX0/D1XHsQoFYFu5T57jCnZeEYQ2GlV7tHpot7d9T7xySO44Po
         7pVQ==
X-Forwarded-Encrypted: i=1; AL+hErFuEFnOa1cOT1jOCss7DiRXYJJuNOWV9H6j+4lU0CHAV9C5xfwF7cQZYuDeKmjkDy2uaM8ZSas=@lists.linux.dev
X-Gm-Message-State: AB4q+uGpDAsKfv0MKWHp6A2pt1oJBLW4h4alShhQJQBE/DZ3gvgi6UAC
	5GBn/itqxjYxU8NHEvODzlYgz32d6LhtAXLaa5gxdWMCwdxYE4rL1ECm
X-Gm-Gg: AZFdTZfhBN+rRLS+bxPguotl/IFFOS/AprLfdwbUz3P05PE7tnzmJqFKOlKnvnWjC+o
	13s4F6pBdWbgUShkCTG2VR3YgeM7dCvjPdpv0oGLcoMLrAP+y38O5qqurT9EJZcM0kgdHk47jDh
	icVAmJ6+UJKK7vMOc38RM4jTW9iSuls670kSIxuAijqLnDHQKmCTxI+TpNetZtveWPH4qplNBV2
	kzq74DpkGAZYDBonF9FGBDVkw6xlsaLur2eH2vi1bEgcK2YlWRXJTDYsry980lFBxXo+kFR0zsq
	zXlooS/o/N6F44DqL8gs0FUVujRMw+z/OKLF9eth/v0pI1iu5hYHb5vb7p+ByyGcReyg0pjCkZK
	v7pztez+IeIKgN4QthfROXzBF+rkhkhvQbxf0nhC3Ws5ENhvn+Q4sJlQQ4EpeOXefEynRtJa9dw
	1xHSKgaGRRTgTdK4Thu1M/2a8nIB+X35cWR6tUSDXoTM43N6vCHjemdzWKZ06AUahqfN2MHQuh+
	zuCGKMmWFGzpYGzUB9c22D4Trlh4QDbCVy4ezSOx1twpUAih7Sy3uyXDl+zIt5sNgsLP1FKM390
	FQpLfja41gv0ULijs66oJNRQXcJsVTG46y4FuUfpnRgzwYitX39t
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr9995859a91.5.1796653958427;
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
Received: from localhost.localdomain ([2001:569:fe33:d600:f41a:cfd7:aa3a:31b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm7059360a91.1.2026.12.07.06.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
From: Kenyan Nagy <kenyan.nagy@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: arm64: selftests: Verify resumption after a forwarded SMCCC call
Date: Mon,  7 Dec 2026 07:32:10 -0700
Message-Id: <20261207143210.1445-1-kenyan.nagy@gmail.com>
X-Mailer: git-send-email 2.36.1.windows.1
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

From: Kenyan Nagy <kenyan.nagy@msvu.ca>

test_filter_fwd_to_user() checks the hypercall exit and its metadata,
then frees the VM. It does not check that userspace can supply a return
value and resume the guest.

Verify the function ID in x0, write a known return value to x0 and run
the vCPU again. Require a synchronization ucall carrying that value.
Reuse the existing guest code and conduit selection.

Tested the selftest built from v7.4-rc3 on Raspberry Pi 4 (Cortex-A72,
Linux 6.18.60+rpt-rpi-v8), with HVC and SMC at EL1, and on a modeled
KVM host (QEMU 11.1.3 TCG, Linux 7.0.0-44-generic) with HVC and SMC
at EL1 and SMC at vEL2. The modeled guest exception level was verified
using a separate diagnostic build.

A test-only wrong-return mutation (0x12345679 instead of 0x12345678)
failed at the expected assertion on the Pi and in both modeled modes.
A separate SMC-only mutation also failed in both modeled modes.
Restored binaries matched the candidate and passed again. Physical
nested virtualization was not tested.

AI assistance: ChatGPT (GPT-6.2) helped identify the test coverage gap,
draft the change, and prepare the qualification harness and changelog.
The work was prompted by downstream ARM64 KVM bring-up and the request
to extend existing upstream regression coverage. Claude reviewed the
reported physical result and suggested additional mode coverage.

Signed-off-by: Kenyan Nagy <kenyan.nagy@msvu.ca>
---
 tools/testing/selftests/kvm/arm64/smccc_filter.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/smccc_filter.c b/tools/testing/selftests/kvm/arm64/smccc_filter.c
index a41ed3e01..4e1aaec1b 100644
--- a/tools/testing/selftests/kvm/arm64/smccc_filter.c
+++ b/tools/testing/selftests/kvm/arm64/smccc_filter.c
@@ -242,9 +242,11 @@ static void expect_call_fwd_to_user(struct kvm_vcpu *vcpu, u32 func_id,
 /* SMCCC calls forwarded to userspace cause KVM_EXIT_HYPERCALL exits */
 static void test_filter_fwd_to_user(void)
 {
+	const u64 ret = 0x12345678;
 	enum smccc_conduit conduit;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
+	struct ucall uc;
 
 	for_each_conduit(conduit) {
 		vm = setup_vm(&vcpu);
@@ -255,6 +257,15 @@ static void test_filter_fwd_to_user(void)
 		vcpu_run(vcpu);
 		expect_call_fwd_to_user(vcpu, PSCI_0_2_FN_PSCI_VERSION, conduit);
 
+		TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.regs[0])),
+			       PSCI_0_2_FN_PSCI_VERSION);
+		vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.regs[0]), ret);
+		vcpu_run(vcpu);
+		if (get_ucall(vcpu, &uc) != UCALL_SYNC)
+			TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+
+		TEST_ASSERT_EQ(uc.args[1], ret);
+
 		kvm_vm_free(vm);
 	}
 }

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

