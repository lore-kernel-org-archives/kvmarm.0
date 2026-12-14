Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240992;
	b=TBSHWdGySfSwnQssjGD2FQNxh1s1tuhzT1bif743+0l0wd09GtvXp4sRM7L2sBciV4wH
	 rqRyD4ZNguqf/a2b9rUhpz1gsOEQLYVmF/+BlpnA+3y5TS6fcA2C2dqtQFfUixOEqepTo
	 BHTSliu4eSGWS++IRCeHib7dXjiPwDq7hP9SWLEKKo/LX4L0ZGQ0UIGnrYE3+b0XEnbex
	 hy0r1/qEv3K3UwXD0wGU8e/kH61n/J+ID8XGK/3r3kCHwLAcqZG7T4Rw3xL8qlOzxnwsN
	 qRDeGfkA9SCEGxMVnJ+kVL7tUQTuoBpWsHtsUmOks7uQ4jA0Xx/AjqjzIaFezO7aG9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240992;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QZjSJ+966dupVIO1+E4wYoVYbioLoyuEIskJORyy7Ho=;
	b=RYYCyJSkFP0+DhBaSoAZHWlPEYWhX9rW4AqqRCO/ywOEOpAwnQ948kM2MBSGusRBBGJ+
	 3Ju8FwGZzgCimkabdP0q1xDcV+hKHvEdkB+rQ9u5XIGY2kPu3BGxlWGLgiIYurq8Mb2PZ
	 RbvBA8tXG0VfV3tgO5sWqyH0r5+NHTBbRYRAky2Uaxatsw9SBFLc298tl1xjOLUwHGwcw
	 TTEG6Dt+3faVXwID+dp85PKSGinCubtTFUPYOakK1UogvzSW4Q9OkdQGJTI+MCh7Toqzd
	 sqgGSfMMbotLHcBWexX0E2PLgEKhxxnF9QT3dn999oc3eqWYbcFMlqHW7Z/KI7cyQZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=krI9HpGl;
	arc=none smtp.remote-ip=95.215.58.27
Received: from mta1.migadu.com (out-27.mta1.migadu.com [95.215.58.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56CF606A6A7
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 09:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56CF606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=krI9HpGl
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=vnmO/jHt0nt8wDY5IwVRh66g+49PozLYNsAaZpgMYns=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240990; v=1; x=1797845790;
 b=krI9HpGlkwZje5wjZu2gpj1mcbWeYMDKBs8tDH1Cf3+4/ma6KacInjceiBNX0i5LawLhw6WW
 xBFA4rXqDFH5757ycm6+VAL6Cy3e2+/btw+tVHk3lraYn0pda+tAtfjLm9w4h9J01XgHRo4hBxd
 bst3Pjr7QYZmzmjfeZx+kWwA=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b467f155917cab3d;
	Mon, 14 Dec 2026 09:36:29 +0000
X-Mizu-Trace-ID: b467f155917cab3d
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
Subject: [PATCH v4 04/18] KVM: selftests: Record the ucall pool's guest physical address
Date: Mon, 14 Dec 2026 09:36:10 +0000
Message-ID: <20261214093625.3652669-5-fuad.tabba@linux.dev>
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

A protected guest has to share the ucall pool with the host before its
first ucall, and only the guest's copy of ucall_pool holds the pool's
address.

Record the pool's guest physical address in struct kvm_vm, so that the
host can pass it to the guest.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tools/testing/selftests/kvm/include/kvm_util.h | 1 +
 tools/testing/selftests/kvm/lib/ucall_common.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/kvm_util.h b/tools/testing/selftests/kvm/include/kvm_util.h
index e2618877619e1..adeae7aebe48f 100644
--- a/tools/testing/selftests/kvm/include/kvm_util.h
+++ b/tools/testing/selftests/kvm/include/kvm_util.h
@@ -149,6 +149,7 @@ struct kvm_vm {
 	struct sparsebit *vpages_mapped;
 	bool has_irqchip;
 	gpa_t ucall_mmio_addr;
+	gpa_t ucall_pool_gpa;
 	gva_t handlers;
 	u32 dirty_ring_size;
 	gpa_t gpa_tag_mask;
diff --git a/tools/testing/selftests/kvm/lib/ucall_common.c b/tools/testing/selftests/kvm/lib/ucall_common.c
index 029ce21f9f2fa..3b9df5735e087 100644
--- a/tools/testing/selftests/kvm/lib/ucall_common.c
+++ b/tools/testing/selftests/kvm/lib/ucall_common.c
@@ -43,6 +43,7 @@ void ucall_init(struct kvm_vm *vm, gpa_t mmio_gpa)
 	}
 
 	write_guest_global(vm, ucall_pool, (struct ucall_header *)gva);
+	vm->ucall_pool_gpa = addr_gva2gpa(vm, gva);
 
 	ucall_arch_init(vm, mmio_gpa);
 }
-- 
2.47.3

