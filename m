Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240989;
	b=KFo8epPZkpW241JWop/vwzPzOUj7a53srp1Nh362ZYD/j/cRBWGCOo0dNkRfEaV0HSeX
	 vykgx99iEd+xwpb/v/kmMWYhqKITEOeA6O7/a75NmBkxpt7CN3q213JuZm6C4pfVX/zvK
	 LbUvuZr2j2bbjWVpxcNq2TOud8aFEZTPxaRyQiW2FbDch2bsjlJ5r1rIIboZuhsFJm84N
	 WSEcGO25RV7Dm1/mwaJ0ICqfB/R8Y2QJR5ma1HUTgm0DdD6KG0OxzagLuE7xuLpWeu3IC
	 IEMxN7+o/lJX3vVv1ENtBbPM7bMo97Mm59wPZm77efMl58YoOKE007GV8KTrvTMW40A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240989;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FZvPJclnZM61nUsXvcFVsbXYMdxtx1pDsK61B0jdCD0=;
	b=IvAb8uENo0u7CHJjdBD4XYueIbPktl8nxuraoJ1LtdmPo1oE68XVyGeuf22eo+sqvigB
	 bX5Xi03p2UfG9Tlf9S8Yga8pGKEM+Q2yT7g52nicABc5CD3Y4qjZvYV+ECqFjbKuaXu2Z
	 jET5JRVVLoCdE5O3PMl9Vrhh15eye09uO53+yE/GvUEcxP+amtcBjhT4QxFUBOM+pO5hR
	 STPZcbVnw//teH6AjTB8JNAlj0R5qJoK4yFS2xkya/A2geT47vA7x1Wq+jzgnfxkAL2zE
	 BI3xpXpnRun1jAAopH21G8R9BhH4qIrhcSHCeaOxc+uf8QKmIapBJqreddrznP8mFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hb3kzKMd;
	arc=none smtp.remote-ip=91.218.175.124
Received: from mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B60B606A331
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 09:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B60B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hb3kzKMd
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=TD6AoV9V8XZmgy8/zW71upb9A78hnWO6I6k4SC+zjRQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240987; v=1; x=1797845787;
 b=Hb3kzKMd5t63gMQ5GZ86H6UDSC4kN0ze9idWn0rYqfQ1kBFz5g9AuR/LZQ4+BT5lPAlf8TTp
 huYp28peZuJlhJzfUT86GJEplubrdeTVy6XXrbM6Tp/dVr7r1VzKCcjVxI7gOlxEzjljHJrdljQ
 BtuYvQntrzDOJw20wvJHe1KE=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3d8a083994dfa2f5;
	Mon, 14 Dec 2026 09:36:26 +0000
X-Mizu-Trace-ID: 3d8a083994dfa2f5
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
Subject: [PATCH v4 01/18] KVM: arm64: selftests: Inject an abort before a vCPU's first run
Date: Mon, 14 Dec 2026 09:36:07 +0000
Message-ID: <20261214093625.3652669-2-fuad.tabba@linux.dev>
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
 .../selftests/kvm/arm64/external_aborts.c     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/external_aborts.c b/tools/testing/selftests/kvm/arm64/external_aborts.c
index 1a858d0d82968..09543a2a31545 100644
--- a/tools/testing/selftests/kvm/arm64/external_aborts.c
+++ b/tools/testing/selftests/kvm/arm64/external_aborts.c
@@ -113,6 +113,27 @@ static void vcpu_run_expect_sync(struct kvm_vcpu *vcpu)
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
+	vcpu_assert_serror_pending(vcpu, false);
+	kvm_vm_free(vm);
+}
+
 extern char test_mmio_abort_insn;
 
 static noinline void test_mmio_abort_guest(void)
@@ -428,6 +449,7 @@ int main(void)
 	test_serror_emulated();
 	test_mmio_ease();
 	test_s1ptw_abort();
+	test_sea_before_run();
 
 	if (!test_supports_el2())
 		return 0;
-- 
2.47.3

