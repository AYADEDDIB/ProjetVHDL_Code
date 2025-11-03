/**********************************************************************/
/*   ____  ____                                                       */
/*  /   /\/   /                                                       */
/* /___/  \  /                                                        */
/* \   \   \/                                                       */
/*  \   \        Copyright (c) 2003-2009 Xilinx, Inc.                */
/*  /   /          All Right Reserved.                                 */
/* /---/   /\                                                         */
/* \   \  /  \                                                      */
/*  \___\/\___\                                                    */
/***********************************************************************/

/* This file is designed for use with ISim build 0xfbc00daa */

#define XSI_HIDE_SYMBOL_SPEC true
#include "xsi.h"
#include <memory.h>
#ifdef __GNUC__
#include <stdlib.h>
#else
#include <malloc.h>
#define alloca _alloca
#endif
static const char *ng0 = "/home/ise/Systeme_Embarque/TP02/TP1/test_add16b.vhd";



static void work_a_2062214053_2372691052_p_0(char *t0)
{
    int64 t1;
    char *t2;
    char *t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    int64 t9;
    char *t10;
    char *t12;
    char *t13;
    char *t14;
    char *t15;
    char *t16;
    int64 t17;
    char *t18;
    char *t20;
    char *t21;
    char *t22;
    char *t23;
    char *t24;
    int64 t25;
    char *t26;
    char *t28;
    char *t29;
    char *t30;
    char *t31;
    char *t32;
    char *t33;

LAB0:    xsi_set_current_line(76, ng0);

LAB3:    t1 = (0 * 1000LL);
    t2 = (t0 + 5842);
    t4 = (t0 + 3704);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t2, 16U);
    xsi_driver_first_trans_delta(t4, 0U, 16U, t1);
    t9 = (350 * 1000LL);
    t10 = (t0 + 5858);
    t12 = (t0 + 3704);
    t13 = (t12 + 56U);
    t14 = *((char **)t13);
    t15 = (t14 + 56U);
    t16 = *((char **)t15);
    memcpy(t16, t10, 16U);
    xsi_driver_subsequent_trans_delta(t12, 0U, 16U, t9);
    t17 = (700 * 1000LL);
    t18 = (t0 + 5874);
    t20 = (t0 + 3704);
    t21 = (t20 + 56U);
    t22 = *((char **)t21);
    t23 = (t22 + 56U);
    t24 = *((char **)t23);
    memcpy(t24, t18, 16U);
    xsi_driver_subsequent_trans_delta(t20, 0U, 16U, t17);
    t25 = (1050 * 1000LL);
    t26 = (t0 + 5890);
    t28 = (t0 + 3704);
    t29 = (t28 + 56U);
    t30 = *((char **)t29);
    t31 = (t30 + 56U);
    t32 = *((char **)t31);
    memcpy(t32, t26, 16U);
    xsi_driver_subsequent_trans_delta(t28, 0U, 16U, t25);
    t33 = (t0 + 3704);
    xsi_driver_intertial_reject(t33, t1, t1);

LAB2:
LAB1:    return;
LAB4:    goto LAB2;

}

static void work_a_2062214053_2372691052_p_1(char *t0)
{
    int64 t1;
    char *t2;
    char *t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    int64 t9;
    char *t10;
    char *t12;
    char *t13;
    char *t14;
    char *t15;
    char *t16;
    int64 t17;
    char *t18;
    char *t20;
    char *t21;
    char *t22;
    char *t23;
    char *t24;
    int64 t25;
    char *t26;
    char *t28;
    char *t29;
    char *t30;
    char *t31;
    char *t32;
    char *t33;

LAB0:    xsi_set_current_line(77, ng0);

LAB3:    t1 = (0 * 1000LL);
    t2 = (t0 + 5906);
    t4 = (t0 + 3768);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    t7 = (t6 + 56U);
    t8 = *((char **)t7);
    memcpy(t8, t2, 16U);
    xsi_driver_first_trans_delta(t4, 0U, 16U, t1);
    t9 = (350 * 1000LL);
    t10 = (t0 + 5922);
    t12 = (t0 + 3768);
    t13 = (t12 + 56U);
    t14 = *((char **)t13);
    t15 = (t14 + 56U);
    t16 = *((char **)t15);
    memcpy(t16, t10, 16U);
    xsi_driver_subsequent_trans_delta(t12, 0U, 16U, t9);
    t17 = (700 * 1000LL);
    t18 = (t0 + 5938);
    t20 = (t0 + 3768);
    t21 = (t20 + 56U);
    t22 = *((char **)t21);
    t23 = (t22 + 56U);
    t24 = *((char **)t23);
    memcpy(t24, t18, 16U);
    xsi_driver_subsequent_trans_delta(t20, 0U, 16U, t17);
    t25 = (1050 * 1000LL);
    t26 = (t0 + 5954);
    t28 = (t0 + 3768);
    t29 = (t28 + 56U);
    t30 = *((char **)t29);
    t31 = (t30 + 56U);
    t32 = *((char **)t31);
    memcpy(t32, t26, 16U);
    xsi_driver_subsequent_trans_delta(t28, 0U, 16U, t25);
    t33 = (t0 + 3768);
    xsi_driver_intertial_reject(t33, t1, t1);

LAB2:
LAB1:    return;
LAB4:    goto LAB2;

}

static void work_a_2062214053_2372691052_p_2(char *t0)
{
    int64 t1;
    char *t2;
    char *t3;
    char *t4;
    char *t5;
    char *t6;
    int64 t7;
    char *t8;
    char *t9;
    char *t10;
    char *t11;
    char *t12;
    char *t13;

LAB0:    xsi_set_current_line(78, ng0);

LAB3:    t1 = (0 * 1000LL);
    t2 = (t0 + 3832);
    t3 = (t2 + 56U);
    t4 = *((char **)t3);
    t5 = (t4 + 56U);
    t6 = *((char **)t5);
    *((unsigned char *)t6) = (unsigned char)2;
    xsi_driver_first_trans_delta(t2, 0U, 1, t1);
    t7 = (750 * 1000LL);
    t8 = (t0 + 3832);
    t9 = (t8 + 56U);
    t10 = *((char **)t9);
    t11 = (t10 + 56U);
    t12 = *((char **)t11);
    *((unsigned char *)t12) = (unsigned char)3;
    xsi_driver_subsequent_trans_delta(t8, 0U, 1, t7);
    t13 = (t0 + 3832);
    xsi_driver_intertial_reject(t13, t1, t1);

LAB2:
LAB1:    return;
LAB4:    goto LAB2;

}


extern void work_a_2062214053_2372691052_init()
{
	static char *pe[] = {(void *)work_a_2062214053_2372691052_p_0,(void *)work_a_2062214053_2372691052_p_1,(void *)work_a_2062214053_2372691052_p_2};
	xsi_register_didat("work_a_2062214053_2372691052", "isim/test_add16b_isim_beh.exe.sim/work/a_2062214053_2372691052.didat");
	xsi_register_executes(pe);
}
