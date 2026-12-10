Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891747;
	b=Afzhv0cKTMb1fZHjRnAuQ+Py0rBwvZaAu0+kBt3Wyr29A/78Oknn3rYk5pcNeSkAQeY1
	 HlbBh9CHScyCy4DW4D6DOdboYC0iWi+ULn1VTeZcXuxNtCJL/9UY3tdGJkAQ+hDbqcnmP
	 q/TZaug/9k9b3B7pGyRQKSgUh0vaeLnkuetTjyQGQAS944vE03qSZp5bI9nkF6v3UxlVB
	 d7SvleLaGWmCiohesHvtTXApytv/140IOAQiqE1FiIZFulKVtwXQijTGB4IqHKk1AdjSD
	 BRNn3hyIknT5kqfIGbX2JuRCOUuW4cPNnGgn/A/Aw+JNNTZi1cFp3oVrZ6Cp9datJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891747;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QZjSJ+966dupVIO1+E4wYoVYbioLoyuEIskJORyy7Ho=;
	b=FzQdDTcNsP45GhkgNORgODuOHQpbEir0I4rpdpP4JaD0qb/fv8UVcmmnpjbtiVMnG/gq
	 lxWT9J2msTXCax7iW4RWuHXW9tN3j80QMIOy3TkIp0vsbdD7ErqCj6UPGG+nKTrevxEvc
	 w4vXg8U195ImV4+cgyVvN37zJaLo+M1O/Bom5sXZXE5CRs7ijkN0scrfkwnemRddJJq0X
	 +KRpXVohT9G5W9c8hqHbjzqR3xy60Ehc5iSkQehZcUGFDp1qK4rBaQ67uJ29i5IfCqdwa
	 j0KcyRiJMQX3vYmBfMWXGEw6X+GTFjiKqqqJBodV+J3oN2lc8DxGbuT5hhZzjPrqIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ITETZD14;
	arc=none smtp.remote-ip=95.215.58.153
Received: from mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE125606A680
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 08:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE125606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ITETZD14
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=vnmO/jHt0nt8wDY5IwVRh66g+49PozLYNsAaZpgMYns=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891745; v=1; x=1797496545;
 b=ITETZD14tmBC3lWY8wpcyYMXFv6c+Xvp3Rug2S5SYBnijgOlQDHut4/EItoTYlMPFD0lQgkq
 hi/w4K5AsMUvGo+iT08YoZv5+/l1VnBsgYDTfJ0zhY9FDEjLw78w1+/X5bFMFy1VxNv1VVoCUHI
 XFp/lviAYPVCBu9er5pdkY1Y=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 838dd0f638f7e9e0;
	Thu, 10 Dec 2026 08:35:44 +0000
X-Mizu-Trace-ID: 838dd0f638f7e9e0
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
Subject: [PATCH v3 04/18] KVM: selftests: Record the ucall pool's guest physical address
Date: Thu, 10 Dec 2026 08:34:59 +0000
Message-ID: <20261210083513.2257593-5-fuad.tabba@linux.dev>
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

