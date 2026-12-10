Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891740;
	b=TzAQOefRr8RI8+CoXVa77QkJhGESw7iPUKxxbsCdWzTYwtOIBZDTpO9wVyrVY0T9ECCA
	 uDoluf35OaQ+ppXpBjLEh1WqCZMMXQoN9t/VTS3ZkFmdhWPsSpvKdKHH+3Ha8oBbwN06E
	 anT8uzb2bU4zQOQfieoANoFi06n0Q/5ZG6YNfo8CJyOHgS8JC8V9b1coVdhKzuw6lVhq2
	 c7DqgrTxcac5+JoWhntijvsIqHLYu+7fIIx3Lb5rt+zkT8uqnL2f9I8Z//6uAIuWUcPI+
	 y3nNWgS+4TdCVqgaiZSpffROyiM7IStqb2KHfcy8le1o92bOUzVMcRDtGmOYPaypeXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891740;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oKsvs7ffxsNSo58C8Ir8RRQdkAGWCWzpn+pcSqqHUJk=;
	b=21aKiVRIRsMfORdonSiStPEZz3x76LiZaTGyCQ0zLDJ2Rpj9GPOvjmyL3OcbvikWozTi
	 ZkiV8H0eQaTfohNFfWzWMWi0mgQK3v+cIn3VJWBbHvgeWY9dDcQ0SNJ85/2eWYxtupqKJ
	 3jNMHSf7FNRvc7oLif9EM/UcWRfpBHubR3xouCLuEXJJuOX2Bs7FSc7S36m7gpPhduO5l
	 +gBZtj125fZRVRZe0NwdkGmVED65YOsBj8o5RsqDWS+PuDc1tHOQPqydfLgeZ6QjVL8z4
	 EMi7XSTccjlzDj6fMM6SpBnB1wQhuKZzJ2pWF92GuZoufRzg3aehjTzBm7mkAHVpx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H83H5Ah2;
	arc=none smtp.remote-ip=95.215.58.132
Received: from mta1.migadu.com (out-132.mta1.migadu.com [95.215.58.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5682C606A325
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 08:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5682C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H83H5Ah2
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=eV8+XzaV1CTKteS+k3wjlYaZAJrnhTM64p0cPnDisC8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891737; v=1; x=1797496537;
 b=H83H5Ah2g17XHRD1dftIJ2ZOaN+kX4WFdf87LYE9k2Tm2MWBHDX8tXl6mhMEjloU9iYxpRS7
 dqNZJiMQW0KYfOfIgHN8o+cri5OhHLe+HE5IZ5l/Yq2ASs9x1l0yEU1w4072Mxx2fW7R2wjOrQ3
 64aa4KJUW/Y/XwoIcMNDlMB4=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 95c6e9e1b5873b9b;
	Thu, 10 Dec 2026 08:35:25 +0000
X-Mizu-Trace-ID: 95c6e9e1b5873b9b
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
Subject: [PATCH v3 01/18] KVM: arm64: selftests: Inject an abort before a vCPU's first run
Date: Thu, 10 Dec 2026 08:34:56 +0000
Message-ID: <20261210083513.2257593-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210083513.2257593-1-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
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

An external abort injected with KVM_SET_VCPU_EVENTS is committed
immediately, even before the vCPU's first run. That panicked the
hypervisor for a non-protected VM on a pKVM host until
commit a2bb5f5c67a95 ("KVM: arm64: Pin the host vCPU before adjusting
its PC under pKVM").

Add a case that injects before the first run and checks that the guest
takes the abort at its entry point.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 .../selftests/kvm/arm64/external_aborts.c     | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/external_aborts.c b/tools/testing/selftests/kvm/arm64/external_aborts.c
index 1a858d0d82968..1a5a5d65ef012 100644
--- a/tools/testing/selftests/kvm/arm64/external_aborts.c
+++ b/tools/testing/selftests/kvm/arm64/external_aborts.c
@@ -113,6 +113,26 @@ static void vcpu_run_expect_sync(struct kvm_vcpu *vcpu)
 	__vcpu_run_expect(vcpu, UCALL_SYNC);
 }
 
+static void test_sea_before_run_guest(void)
+{
+	GUEST_FAIL("Guest ran before taking the injected abort");
+}
+
+/* Test that an abort injected before the vCPU's first run is taken at its entry point. */
+static void test_sea_before_run(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm = vm_create_with_dabt_handler(&vcpu, test_sea_before_run_guest,
+							expect_sea_handler);
+
+	expected_abort_pc = (u64)test_sea_before_run_guest;
+	sync_global_to_guest(vm, expected_abort_pc);
+
+	vcpu_inject_sea(vcpu);
+	vcpu_run_expect_done(vcpu);
+	kvm_vm_free(vm);
+}
+
 extern char test_mmio_abort_insn;
 
 static noinline void test_mmio_abort_guest(void)
@@ -428,6 +448,7 @@ int main(void)
 	test_serror_emulated();
 	test_mmio_ease();
 	test_s1ptw_abort();
+	test_sea_before_run();
 
 	if (!test_supports_el2())
 		return 0;
-- 
2.47.3

