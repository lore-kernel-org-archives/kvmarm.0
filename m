Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032843;
	b=nQlNNN6cg3zi+DokNnlrL1rpok17LdZIiAINVvaISTIjJAB4J6ydbB1/JPyZ77hZUo5h
	 Fw+IPXsEww3amtCl56lWpdYVaFbEqhSryddAQ5hMabI4lIMzNlqJS/ZB9e1IKI8RRUbAu
	 S1jFwz6HlpdqIb/zpB9EHgne66R0SOUdvm29yILqQ2lg5EGjUrWDHlodt4NwnhSz8UIQQ
	 G31QLZK7NUeT18wWv4C4VySka61MYSbP2yCrdXhXY4S9gBAnPWVs9u/A+S4U5am2NfHN2
	 vZfSk8feTUrSzt1FtMVEfVeLLoS0qFGp55BCMf/Hgr+FyyjYMCGW1M8aBMi1m/P2xzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=;
	b=Ywusoj1Cd4XNnKYFZkvfcfMBwiRPwB27yhzmfo6MHqB+VmOmg88kPFW8pT1m1qknvY+J
	 uXcL8K348B7ogvrpvW4Al+JgnZqUYoVxLkzh1/SCY32HEBefLAJ1VGKi6LEnBnwKzFVc9
	 xILS7hlXzLx5iBB0qQXeSold1apnMIGWjAm0Qqm9ejRPpkO5dd6TcQ3TTWDeBr4k2SNRw
	 OhRGs7Vn0+xWnPFXYe+rONREDMwTsWmp6K3hwX49xyVDTbpr6DDxVrkaGPq7XXWVgqTRE
	 NpI8vCmLiWxUxTJvgO92j8i8wH8tIcCp+zrDTMOOvA5UsKwxVNrQcTtnLC6MBbHqBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqTjh4yt;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB16606A31A
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 13:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqTjh4yt
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso846311a91.2
        for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 05:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032842; x=1798637642; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=;
        b=sqTjh4ytLLYH89pMUD26zYSxLVmc8mXxV4CwRk+wuKDV3BnqYIijVKx0bI9sTtxMVE
         Aytlm7l5n8HoGbGxvB0cTKonXXVd9hlOXAj/6jMcsj3qExFa0/exo9RTD9Ok3jRbsgUs
         gglnsz8gJbamErlfmtHYE4jZNkxQ+gpuDzojUh562oZDGeNYJjy5/MPoGOoaQpbto8m+
         L+MW/8XsmZV0jCO7N26oig9Jic++0OFGvfODj+d/EAkbXoFhFc92NBdRD5WQx6C0JWnE
         iIgWRnwAAtTrn7ThNDWBwBzaD6mBTDmsKI1IXyk9jVaqSlMiZdtGVq4YaKlpGJs7bEaY
         rLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032842; x=1798637642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=;
        b=2A1n4hJQymH+R2km8TOUt3T7b3lTg0Rz1+Hy/vQ+jyV6OgV+3W30Aba+eNdCE5rDb1
         In+hs3r/zKl0A7HfPyCFVzSU2Kl4FQBBnUX3qWE+SNgw7qi56X9Ssp7FXZZR3yqinlV3
         butk85CWTFbQmnUjPTcitk36OUl2Bed7PJD8qtx3PFBUWcIZ+UClYg+0UqeJxnaAqYg7
         +CgzDTsg+PC5W/Fd9RnJPwQMvmGEJbBZLj+OG52zZMbThKmbbnqXaesFDp7o6DVU1OA/
         aUVcKDBZSnwWKJu57sI3L1km+RNNcxUOrz0VVgJTXBdDpQpX2dJkkI7rE5o0TEKiXO8+
         wEEw==
X-Forwarded-Encrypted: i=1; AL+hErF6fTzPeYReOMomRtuxuXe03EQiRd+bIGFhe6J6yHMxZUeaCgkGlijarKTHCVQctfSIpGUmjhk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGmYsXylZTuAXmh+DYOpqPlhBnb1q5VjE4ODjcCWSdq9AwP/pxZ
	Ln76FghWrA4t9+hc4yqs2mgJwUwqkyMLvM/yFpf5bWc+hRHkDRlMzGGc
X-Gm-Gg: AZFdTZfWegR03x7koYZF6wpswXtbnddDa/p36zEDgCEx4vHFQ97Dv2tpzKncWT0nr9Y
	Apwut70+DQWKMkdbubWne3SoXrGim+BLSZZjgd1Vc3NJ5XFbmUgfYiPAvdrAm3oKkMlFjmZQrjk
	DvxMwKYFywGKBWtJVTwNjpxY61m49dURrI4Llp0Yu0zcyXq/xJhD7ZwwqkEH1ATj0RhB4vIbTBm
	MtCVdJazxeeertHt2En5AMy4JuP1LqprRCh7a/QZ16Nx5XGqoeNQzkYRzY23l3ohmDi8En9qcDQ
	RCuq7zdjQN3I9drQ/Scmbh0Y0YOC4/q6E5nJTta12uTUnb9OeiXJI3YGEiNezbR3FDCmbeLV1w0
	PJi08rjxTE1S2ntqgCtQuTCDvLrEVpIl7knM/jRX259aABxnBFxtuHlPMBVKR8eRD/lUfB0PYfi
	IuGx8uumNEXVjc1LZM9w/5nzWzylSUj1keDYeUB5thB2gHBZlzM9XjsJQ1XSRfa2b/S3SgqSpPr
	/WoxtMSec6DY58nNFJuRFM/eO9FAVGVXPxPvtuLrVkW7zUa0LlAhGps6jOFaUqlIQMGnvV8yIwc
	kzcHKPK+XjtZMVOvkd0WB3PqVP27UnMX43C6jhnBHiVs3JaA4g9Zef2wiGnTcZ51IyhbeKJLStv
	sHXMxPA==
X-Received: by 2002:a17:90b:3c83:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3bbbb8df971mr4158486a91.53.1798032841883;
        Wed, 23 Dec 2026 05:34:01 -0800 (PST)
Received: from [192.168.255.10] ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7d64c49dsm9256204a91.3.2026.12.23.05.33.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:34:01 -0800 (PST)
Message-ID: <61f10312-1d0e-47e8-bb50-816185659642@gmail.com>
Date: Wed, 23 Dec 2026 21:33:58 +0800
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: arm64: selftests: Don't test invalid values for NV's
 view of ID_AA64DFR0_EL1.DoubleLock
To: Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>, Joey Gouly <joey.gouly@arm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Oliver Upton <oupton@kernel.org>,
 Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>,
 kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261211131212.2774048-1-maz@kernel.org>
Content-Language: en-US
From: Like Xu <like.xu.linux@gmail.com>
In-Reply-To: <20261211131212.2774048-1-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 9:12 PM, Marc Zyngier wrote:
> Since 49da9872a6a6f ("KVM: arm64: nv: Don't erroneously claim
> FEAT_DoubleLock for NV VMs"), we accept userspace claiming that
> FEAT_DoubleLock is implemented even if we don't support it with NV
> (and blindly ignore the invalid value write).
> 
> As a result, set_id_regs fails at the very first hurdle, once more
> proving that *nobody* runs these tests for real.
> 
> Nonetheless, and in anticipation of even more brokenness, let's
> create differenciated check-lists for EL1 and EL2, and exclude
> ID_AA64DFR0_EL1.DoubleLock from the EL2 list.
> 
> Similarly, ID_DFR0_EL1 is dropped from the EL2 testing, as we are
> not in the parallel universe where AArch32 and NV actually coexist.
> 
> Signed-off-by: Marc Zyngier <maz@kernel.org>

Tested-by: Like Xu <likexu@tencent.com>

> ---
>   .../testing/selftests/kvm/arm64/set_id_regs.c | 49 ++++++++++++++++---
>   1 file changed, 43 insertions(+), 6 deletions(-)
> 
> diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/testing/selftests/kvm/arm64/set_id_regs.c
> index 1d2cc25cb3f4c..2d153c8e251ed 100644
> --- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
> +++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c
> @@ -84,6 +84,17 @@ static const struct reg_ftr_bits ftr_id_aa64dfr0_el1[] = {
>   	REG_FTR_END,
>   };
>   
> +/*
> + * The NV handling of this register accepts an invalid value for
> + * DoubleLock, as per 49da9872a6a6fa. Don't test this field.
> + */
> +static const struct reg_ftr_bits ftr_id_aa64dfr0_el1_nv[] = {
> +	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, WRPs, 0),
> +	S_REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, PMUVer, 0),
> +	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, DebugVer, ID_AA64DFR0_EL1_DebugVer_IMP),
> +	REG_FTR_END,
> +};
> +
>   static const struct reg_ftr_bits ftr_id_dfr0_el1[] = {
>   	S_REG_FTR_BITS(FTR_LOWER_SAFE, ID_DFR0_EL1, PerfMon, ID_DFR0_EL1_PerfMon_PMUv3),
>   	REG_FTR_BITS(FTR_LOWER_SAFE, ID_DFR0_EL1, CopDbg, ID_DFR0_EL1_CopDbg_Armv8),
> @@ -232,7 +243,7 @@ static const struct reg_ftr_bits ftr_id_aa64zfr0_el1[] = {
>   		.ftr_bits = &((table)[0]),	\
>   	}
>   
> -static struct test_feature_reg test_regs[] = {
> +static struct test_feature_reg test_regs_el1[] = {
>   	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1),
>   	TEST_REG(SYS_ID_DFR0_EL1, ftr_id_dfr0_el1),
>   	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
> @@ -248,6 +259,24 @@ static struct test_feature_reg test_regs[] = {
>   	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
>   };
>   
> +static struct test_feature_reg test_regs_el2[] = {
> +	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1_nv),
> +	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
> +	TEST_REG(SYS_ID_AA64ISAR1_EL1, ftr_id_aa64isar1_el1),
> +	TEST_REG(SYS_ID_AA64ISAR2_EL1, ftr_id_aa64isar2_el1),
> +	TEST_REG(SYS_ID_AA64ISAR3_EL1, ftr_id_aa64isar3_el1),
> +	TEST_REG(SYS_ID_AA64PFR0_EL1, ftr_id_aa64pfr0_el1),
> +	TEST_REG(SYS_ID_AA64PFR1_EL1, ftr_id_aa64pfr1_el1),
> +	TEST_REG(SYS_ID_AA64MMFR0_EL1, ftr_id_aa64mmfr0_el1),
> +	TEST_REG(SYS_ID_AA64MMFR1_EL1, ftr_id_aa64mmfr1_el1),
> +	TEST_REG(SYS_ID_AA64MMFR2_EL1, ftr_id_aa64mmfr2_el1),
> +	TEST_REG(SYS_ID_AA64MMFR3_EL1, ftr_id_aa64mmfr3_el1),
> +	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
> +};
> +
> +static struct test_feature_reg *test_regs;
> +static int nregs;
> +
>   #define GUEST_REG_SYNC(id) GUEST_SYNC_ARGS(0, id, read_sysreg_s(id), 0, 0);
>   
>   static void guest_code(void)
> @@ -457,7 +486,7 @@ static void test_vm_ftr_id_regs(struct kvm_vcpu *vcpu, bool aarch64_only)
>   	memset(range.reserved, 0, sizeof(range.reserved));
>   	vm_ioctl(vcpu->vm, KVM_ARM_GET_REG_WRITABLE_MASKS, &range);
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		const struct reg_ftr_bits *ftr_bits = test_regs[i].ftr_bits;
>   		u32 reg_id = test_regs[i].reg;
>   		u64 reg = KVM_ARM64_SYS_REG(reg_id);
> @@ -649,7 +678,7 @@ static u64 reset_mutable_bits(u32 id, u64 val)
>   {
>   	struct test_feature_reg *reg = NULL;
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		if (test_regs[i].reg == id) {
>   			reg = &test_regs[i];
>   			break;
> @@ -791,7 +820,7 @@ static void test_reset_preserves_id_regs(struct kvm_vcpu *vcpu)
>   	 */
>   	aarch64_vcpu_setup(vcpu, NULL);
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++)
> +	for (int i = 0; i < nregs; i++)
>   		test_assert_id_reg_unchanged(vcpu, test_regs[i].reg);
>   
>   	test_assert_id_reg_unchanged(vcpu, SYS_MPIDR_EL1);
> @@ -855,7 +884,7 @@ static void test_idreg_frozen_after_failed_run(void)
>   	 * finalization, so that a rejection means the registers are final
>   	 * rather than the value being invalid.
>   	 */
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		const struct reg_ftr_bits *ftr_bits = test_regs[i].ftr_bits;
>   		u32 reg_id = test_regs[i].reg;
>   		u64 reg = KVM_ARM64_SYS_REG(reg_id);
> @@ -934,6 +963,14 @@ int main(void)
>   	vcpu = vm_vcpu_add(vm, 0, guest_code);
>   	kvm_arch_vm_finalize_vcpus(vm);
>   
> +	if (vm_supports_el2(vm)) {
> +		test_regs = test_regs_el2;
> +		nregs = ARRAY_SIZE(test_regs_el2);
> +	} else {
> +		test_regs = test_regs_el1;
> +		nregs = ARRAY_SIZE(test_regs_el1);
> +	}
> +
>   	/* Check for AARCH64 only system */
>   	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64PFR0_EL1));
>   	el0 = FIELD_GET(ID_AA64PFR0_EL1_EL0, val);
> @@ -942,7 +979,7 @@ int main(void)
>   	ksft_print_header();
>   
>   	test_cnt = 4 + MPAM_IDREG_TEST + MTE_IDREG_TEST;
> -	for (i = 0; i < ARRAY_SIZE(test_regs); i++)
> +	for (i = 0; i < nregs; i++)
>   		for (j = 0; test_regs[i].ftr_bits[j].type != FTR_END; j++)
>   			test_cnt++;
>   

