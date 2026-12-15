Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352122;
	b=s79qtFo5+nogartLxdHaZYjfmw0NERLsrQgq47xNmZa5XWkivxCVFbyDrqE4d/gP1Qo9
	 iElWm5Peo7LqlxQQxKTz46YM/Da4ikb3YNj0KhLwz6HOKjw2fxK4JHBdHpFU4lnWKiH/x
	 XfsELrG70eCbP74VilaNBjLlukUy7MZXXRGa4rb1iHVtf0EFz4j4BphgXDunD177SC2T4
	 iHGselzxJJ3SbXP4cs+r65hExn5m46vMBzu+6HeODX8eoUs8HXFzRRH4FeX7I5I27ilY1
	 68sNfUpQVloAEeukcT8uyTUAjwBBxwrHmejInqCrVXJHKp8AKI2kCEhnaMHAMH/HvLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352122;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VOQROfzDNME5vhRxkLYIbgVHKKFb3NTm/tXBdvPgeYk=;
	b=Nr5f0t2d/zBFeAKaDOMLllR5MjdlYA4LwZm5SIGvzRvDmy/q8ncVnFAOoqol6m5sG/5L
	 qKgM0mL95lxGnC7tu2tct3MfWy5Aa/ti748Gvr38brX85XWwrFyOcCG4zLCcuJleAEl20
	 TcVnmJHvmU/XdFw3rc4ieL4cYfHVV5ZXFRPJEZ7ChOIAoFlAXIBn3xWilX1Z9obNjPnGF
	 mfk9Fzc6qIuS19U0rdpzGzopac+d4dZWcrfY834YP2cs/YjurP1SwW9zYCDuS+y5GoNti
	 Rs4G3UMrmhL/Hu6Ms6rl7uhOFxqReYlepmRcQ1Lw/tWieW8G/cyPQgHc2YpBW/5yWyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkbF0wxP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EACA606A336;
	Tue, 15 Dec 2026 16:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkbF0wxP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797352122;
	b=G8ERXsufFanKmdT/Xlimefsxu7MMMY7+3R8VmKoEy4awnCq214BabTmABdmO3qvjaiwj
	 rGQ0B3pK7bcg6y5FHYILBZ6eNieXLQlVuyrakmH3J6TYtuapYrUxn/N99vdtjs5W3FxAG
	 358sjoSRBeQORomP8dC9EVQydwzT8NgV4r6jbWYMXQBd0pdl7UzvflCDeYDA7eHJpM+NU
	 eGYL8ptcvpnmPllMCkU/Hligv9sEANJybxSdJPUzeuteR1UH4/+2XPU6/zVR5rB58SsV1
	 GsfLtzSMimI5a1BzMKkeqk74buR1N/SMBckrmNuSU7UdqmpO4Sp5itmjHWR/otb2PHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352122;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VOQROfzDNME5vhRxkLYIbgVHKKFb3NTm/tXBdvPgeYk=;
	b=vs2icFVlSt5xYtQjdICXluJ51dEibm/fzGC1gDK8z+pi8j6PSd/HRQ1Pv9xNno5UA45U
	 jY/SOrMZJ/gBbFQ4r+gn91dlhB3ZvJgWEGwGB1jFi00W7JqVKtHa1lG/IAnxZEf7cOmvm
	 /uqjbtZy6ZzUX/qkIZJgHAeoNTVOVCDvZIWmAOzh1AjZ+kZ9ZliqdU00G2hPfYrwCJcid
	 0DOFa6mj7z9cPvhRyPXrhy6TDRYvD8C1bJIPGAVDHWTH/TmLdeegTrSNMcKJ6BNG0aLu4
	 6zq6LtaOq63GqewTwjy2xIVtHOntdFQuS1DaN+WhP+ZCg5CF55zZf3NgWWGs7+v54fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 66EAC1F01566;
	Tue, 15 Dec 2026 16:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352122;
	bh=VOQROfzDNME5vhRxkLYIbgVHKKFb3NTm/tXBdvPgeYk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SkbF0wxP7qfT4jP+ljKj6xlEdXyOtK2qeort4vkhFLWUCghwJz7xB+kqQ2wX4hdm9
	 m9HirbM9kUSiXLG4E4FKOI/SvnIrI79rsBkbrSOzGWbT23RX0qHpc0J7vgm/XZmWwq
	 jUjt+li2leXdkuRtcEucjpLWen+iQPDnBFSNw4d3AflWmLO/YJTJWUrLlnH+mUB9Hj
	 VAbS91KVXPtzEpr5LXUfnJhbylOwXbCSQOTy+BSYQ7rp1JiACwOyYt8HSi/IcaicIb
	 u6keb5ZeQI6pzVK85adwl+9aeGrmhDmqgYyXlxYd6LXMh4LuIQ01/qBwkH33fu2rr7
	 8wNi8NbFT0KmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E888B5426D;
	Tue, 15 Dec 2026 16:28:40 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 17:28:39 +0100
Subject: [PATCH 2/2] KVM: arm64: selftests: Test ITS base address retry
 after a full MMIO bus
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-vgic-its-iodev-rollback-v1-2-ebc0e005e306@gmail.com>
References: <20261215-vgic-its-iodev-rollback-v1-0-ebc0e005e306@gmail.com>
In-Reply-To: <20261215-vgic-its-iodev-rollback-v1-0-ebc0e005e306@gmail.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352119; l=3367;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=jH/crbrJaGVBYjOL7MssB7ASUxn8xeolNbo1r21XXjg=;
 b=YjjV7u9gTE0V5Devg/xgW9EojPl9W7wrghk+ZfvwJmhY21fmh9nM8S2hOPQBJs0u+GNwuHaZS
 eqv3kWEEQVkDx37a00ComrDwEjHmhUOMHj9rtt0WUFaibOtsofeynWc
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reply-To: raffaele.tranfaglia@gmail.com
Content-Transfer-Encoding: 7bit

From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Fill the MMIO bus with coalesced MMIO zones, which count towards its
device limit, so that setting the ITS base address fails with -ENOSPC.
Check that the failed address is not kept, then free one zone and check
that the base address can be set.

Without the fix, the address read back after the failure is the one
that could not be registered.

Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
---
 tools/testing/selftests/kvm/arm64/vgic_init.c | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_init.c b/tools/testing/selftests/kvm/arm64/vgic_init.c
index 5a30f3cb039b..9db51d6c870a 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_init.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_init.c
@@ -774,6 +774,73 @@ static void test_v3_its_region(void)
 	vm_gic_destroy(&v);
 }
 
+#define ITS_RETRY_BASE		0x400000
+#define ITS_RETRY_ZONES_BASE	0x10000000
+#define ITS_RETRY_ZONE_SIZE	8
+#define ITS_RETRY_MAX_ZONES	2000
+
+static int its_retry_add_zone(struct kvm_vm *vm, int i)
+{
+	struct kvm_coalesced_mmio_zone zone = {
+		.addr = ITS_RETRY_ZONES_BASE + i * ITS_RETRY_ZONE_SIZE,
+		.size = ITS_RETRY_ZONE_SIZE,
+	};
+
+	return __vm_ioctl(vm, KVM_REGISTER_COALESCED_MMIO, &zone);
+}
+
+/*
+ * Coalesced MMIO zones count towards the limit of devices on the MMIO bus.
+ * Fill the bus with them so that registering the ITS frame fails, then free
+ * one zone and check that the ITS base address can be set.
+ */
+static void test_v3_its_region_retry(void)
+{
+	struct kvm_vcpu *vcpus[NR_VCPUS];
+	struct vm_gic v;
+	int its_fd, ret, i;
+	u64 addr;
+
+	v = vm_gic_create_with_vcpus(KVM_DEV_TYPE_ARM_VGIC_V3, NR_VCPUS,
+				     guest_code, vcpus);
+	its_fd = kvm_create_device(v.vm, KVM_DEV_TYPE_ARM_VGIC_ITS);
+
+	for (i = 0; i < ITS_RETRY_MAX_ZONES; i++) {
+		ret = its_retry_add_zone(v.vm, i);
+		if (ret)
+			break;
+	}
+	TEST_ASSERT(i && ret && errno == ENOSPC,
+		    "fill the MMIO bus with coalesced MMIO zones");
+
+	addr = ITS_RETRY_BASE;
+	ret = __kvm_device_attr_set(its_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+				    KVM_VGIC_ITS_ADDR_TYPE, &addr);
+	TEST_ASSERT(ret && errno == ENOSPC,
+		    "register ITS region on a full MMIO bus");
+
+	kvm_device_attr_get(its_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+			    KVM_VGIC_ITS_ADDR_TYPE, &addr);
+	TEST_ASSERT(addr != ITS_RETRY_BASE,
+		    "ITS base kept after a failed registration");
+
+	kvm_vm_unregister_coalesced_io(v.vm, ITS_RETRY_ZONES_BASE,
+				       ITS_RETRY_ZONE_SIZE, false);
+
+	addr = ITS_RETRY_BASE;
+	ret = __kvm_device_attr_set(its_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+				    KVM_VGIC_ITS_ADDR_TYPE, &addr);
+	TEST_ASSERT(!ret, "retry ITS region after freeing a zone, errno = %d",
+		    errno);
+
+	kvm_device_attr_get(its_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+			    KVM_VGIC_ITS_ADDR_TYPE, &addr);
+	TEST_ASSERT_EQ(addr, ITS_RETRY_BASE);
+
+	close(its_fd);
+	vm_gic_destroy(&v);
+}
+
 static void test_v3_nassgicap(void)
 {
 	struct kvm_vcpu *vcpus[NR_VCPUS];
@@ -1083,6 +1150,7 @@ void run_tests(u32 gic_dev_type)
 		test_v3_last_bit_single_rdist();
 		test_v3_redist_ipa_range_check_at_vcpu_run();
 		test_v3_its_region();
+		test_v3_its_region_retry();
 		test_v3_sysregs();
 		test_v3_nassgicap();
 	}

-- 
2.56.0


